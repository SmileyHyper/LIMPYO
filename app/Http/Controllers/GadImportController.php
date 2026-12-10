<?php

namespace App\Http\Controllers;

use App\Models\GadParticipationRecord;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Inertia\Inertia;
use Inertia\Response;
use SimpleXMLElement;
use ZipArchive;

class GadImportController extends Controller
{
    private const CAMPUSES = ['Main Campus', 'Tomas Oppus', 'Bontoc', 'San Juan', 'Hinunangan', 'Maasin City'];

    public function index(Request $request): Response
    {
        return Inertia::render('GadImport', [
            'campuses' => self::CAMPUSES,
            'preview' => $request->session()->get('gad_import_preview'),
            'result' => $request->session()->get('gad_import_result'),
        ]);
    }

    public function preview(Request $request): RedirectResponse
    {
        $request->validate([
            'file' => ['required', 'file', 'max:10240', 'extensions:csv,xlsx'],
        ]);

        $file = $request->file('file');
        $sourceRows = strtolower($file->getClientOriginalExtension()) === 'xlsx'
            ? $this->readExcel($file->getRealPath())
            : $this->readCsv($file->getRealPath());

        $preview = $this->validateRows($sourceRows);
        $request->session()->put('gad_import_rows', $preview['validRows']);
        $request->session()->put('gad_import_skipped', $preview['skipped']);
        $request->session()->flash('gad_import_preview', [
            'fileName' => $file->getClientOriginalName(),
            'rows' => $preview['rows'],
            'validCount' => count($preview['validRows']),
            'skippedCount' => $preview['skipped'],
        ]);

        return redirect()->route('gad-import.index');
    }

    public function store(Request $request): RedirectResponse
    {
        $rows = $request->session()->get('gad_import_rows', []);
        $skipped = (int) $request->session()->get('gad_import_skipped', 0);

        if ($rows === []) {
            return redirect()->route('gad-import.index')->with('gad_import_result', [
                'added' => 0,
                'skipped' => $skipped,
                'message' => 'There were no valid rows to add.',
            ]);
        }

        $added = 0;
        DB::transaction(function () use ($rows, &$added, &$skipped): void {
            foreach ($rows as $row) {
                $exists = GadParticipationRecord::query()
                    ->where('campus', $row['campus'])
                    ->where('activity_name', $row['activity_name'])
                    ->whereDate('activity_date', $row['activity_date'])
                    ->exists();

                if ($exists) {
                    $skipped++;

                    continue;
                }

                GadParticipationRecord::create($row);
                $added++;
            }
        });

        $request->session()->forget(['gad_import_rows', 'gad_import_skipped']);

        return redirect()->route('gad-import.index')->with('gad_import_result', [
            'added' => $added,
            'skipped' => $skipped,
            'message' => "Import complete: {$added} rows added and {$skipped} skipped.",
        ]);
    }

    /** @return array<int, array<int, string>> */
    private function readCsv(string $path): array
    {
        $handle = fopen($path, 'r');
        if ($handle === false) {
            return [];
        }

        $rows = [];
        while (($row = fgetcsv($handle)) !== false) {
            $rows[] = array_map(static fn ($value): string => trim((string) $value), $row);
        }
        fclose($handle);

        return $rows;
    }

    /** @return array<int, array<int, string>> */
    private function readExcel(string $path): array
    {
        $archive = new ZipArchive;
        if ($archive->open($path) !== true) {
            return [];
        }

        $namespace = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
        $sharedStrings = [];
        $sharedXml = $archive->getFromName('xl/sharedStrings.xml');
        if ($sharedXml !== false) {
            $sharedDocument = simplexml_load_string($sharedXml, SimpleXMLElement::class, LIBXML_NONET);
            if ($sharedDocument !== false) {
                foreach ($sharedDocument->children($namespace)->si as $item) {
                    $text = '';
                    foreach ($item->children($namespace)->t as $part) {
                        $text .= (string) $part;
                    }
                    if ($text === '') {
                        foreach ($item->children($namespace)->r as $run) {
                            $text .= (string) $run->children($namespace)->t;
                        }
                    }
                    $sharedStrings[] = $text;
                }
            }
        }

        $sheetXml = $archive->getFromName('xl/worksheets/sheet1.xml');
        $archive->close();
        if ($sheetXml === false) {
            return [];
        }

        $sheet = simplexml_load_string($sheetXml, SimpleXMLElement::class, LIBXML_NONET);
        if ($sheet === false) {
            return [];
        }

        $rows = [];
        foreach ($sheet->children($namespace)->sheetData->children($namespace)->row as $row) {
            $values = [];
            foreach ($row->children($namespace)->c as $cell) {
                $reference = (string) $cell['r'];
                preg_match('/^[A-Z]+/', $reference, $letters);
                $column = 0;
                foreach (str_split($letters[0] ?? 'A') as $letter) {
                    $column = ($column * 26) + ord($letter) - 64;
                }
                $cellValue = (string) $cell->children($namespace)->v;
                $type = (string) $cell['t'];
                if ($type === 's') {
                    $cellValue = $sharedStrings[(int) $cellValue] ?? '';
                } elseif ($type === 'inlineStr') {
                    $cellValue = (string) $cell->children($namespace)->is->children($namespace)->t;
                }
                $values[$column - 1] = trim($cellValue);
            }
            if ($values !== []) {
                ksort($values);
                $rowWidth = max(array_keys($values)) + 1;
                $rows[] = array_values(array_replace(array_fill(0, $rowWidth, ''), $values));
            }
        }

        return $rows;
    }

    /** @param array<int, array<int, string>> $sourceRows
     * @return array{rows: array<int, array<string, mixed>>, validRows: array<int, array<string, mixed>>, skipped: int}
     */
    private function validateRows(array $sourceRows): array
    {
        if ($sourceRows === []) {
            return ['rows' => [['row' => 1, 'valid' => false, 'message' => 'The file is empty or could not be read.']], 'validRows' => [], 'skipped' => 1];
        }

        $headers = array_map(static fn ($header): string => strtolower(str_replace(' ', '_', trim((string) $header))), $sourceRows[0]);
        $required = ['campus', 'activity_name', 'activity_date', 'women_count', 'men_count'];
        if (array_diff($required, $headers) !== []) {
            return ['rows' => [['row' => 1, 'valid' => false, 'message' => 'Header row must include campus, activity_name, activity_date, women_count, and men_count.']], 'validRows' => [], 'skipped' => 1];
        }

        $positions = array_flip($headers);
        $existingKeys = GadParticipationRecord::query()->get(['campus', 'activity_name', 'activity_date'])->mapWithKeys(fn ($record): array => [
            $this->recordKey($record->campus, $record->activity_name, $record->activity_date->format('Y-m-d')) => true,
        ])->all();
        $seenKeys = [];
        $validRows = [];
        $previewRows = [];
        $skipped = 0;

        foreach (array_slice($sourceRows, 1, null, true) as $sourceIndex => $sourceRow) {
            if (count(array_filter($sourceRow, static fn ($value): bool => trim((string) $value) !== '')) === 0) {
                continue;
            }

            $rowNumber = $sourceIndex + 1;
            $read = static fn (string $name): string => trim((string) ($sourceRow[$positions[$name]] ?? ''));
            $campus = $read('campus');
            $activity = $read('activity_name');
            $date = $this->normalizeExcelDate($read('activity_date'));
            $women = $read('women_count');
            $men = $read('men_count');
            $issues = [];

            if (! in_array($campus, self::CAMPUSES, true)) {
                $issues[] = 'Campus must match one of the six SLSU campuses.';
            }
            if ($activity === '' || mb_strlen($activity) > 255) {
                $issues[] = 'Activity name is required and must be at most 255 characters.';
            }
            if (! preg_match('/^\d{4}-\d{2}-\d{2}$/', $date) || ! $this->isValidDate($date)) {
                $issues[] = 'Date must be a valid date in YYYY-MM-DD format.';
            }
            if (! preg_match('/^\d+$/', $women)) {
                $issues[] = 'Women count must be a whole number of zero or more.';
            }
            if (! preg_match('/^\d+$/', $men)) {
                $issues[] = 'Men count must be a whole number of zero or more.';
            }

            if ($issues === []) {
                $key = $this->recordKey($campus, $activity, $date);
                if (isset($existingKeys[$key]) || isset($seenKeys[$key])) {
                    $issues[] = 'This campus, activity, and date already appear in the data or file.';
                } else {
                    $seenKeys[$key] = true;
                    $validRows[] = [
                        'campus' => $campus,
                        'activity_name' => $activity,
                        'activity_date' => $date,
                        'women_count' => (int) $women,
                        'men_count' => (int) $men,
                    ];
                }
            }

            if ($issues !== []) {
                $skipped++;
            }
            $previewRows[] = [
                'row' => $rowNumber,
                'campus' => $campus,
                'activity' => $activity,
                'date' => $date,
                'women' => $women,
                'men' => $men,
                'valid' => $issues === [],
                'message' => implode(' ', $issues),
            ];
        }

        return ['rows' => $previewRows, 'validRows' => $validRows, 'skipped' => $skipped];
    }

    private function normalizeExcelDate(string $value): string
    {
        if (preg_match('/^\d+(?:\.\d+)?$/', $value) && (float) $value > 20000) {
            return gmdate('Y-m-d', (int) (((float) $value - 25569) * 86400));
        }

        return $value;
    }

    private function isValidDate(string $value): bool
    {
        [$year, $month, $day] = array_map('intval', explode('-', $value));

        return checkdate($month, $day, $year);
    }

    private function recordKey(string $campus, string $activity, string $date): string
    {
        return mb_strtolower($campus.'|'.$activity.'|'.$date);
    }
}
