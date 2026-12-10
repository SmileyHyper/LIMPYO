import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head, router, useForm } from "@inertiajs/react";
import { useRef } from "react";

type PreviewRow = { row: number; campus: string; activity: string; date: string; women: string; men: string; valid: boolean; message: string };

function downloadTemplate() {
    const csv = "campus,activity_name,activity_date,women_count,men_count\nMain Campus,Orientation,2026-12-09,30,20\n";
    const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
    const link = document.createElement("a");
    link.href = url;
    link.download = "gad-participation-template.csv";
    link.click();
    URL.revokeObjectURL(url);
}

export default function GadImport({ preview, result }: { campuses: string[]; preview: { fileName: string; rows: PreviewRow[]; validCount: number; skippedCount: number } | null; result: { added: number; skipped: number; message: string } | null }) {
    const fileInput = useRef<HTMLInputElement>(null);
    const { data, setData, post, processing, errors, reset } = useForm<{ file: File | null }>({ file: null });

    function submitFile(event: React.FormEvent) {
        event.preventDefault();
        post(route("gad-import.preview"), { forceFormData: true, preserveScroll: true, onSuccess: () => { reset(); if (fileInput.current) fileInput.current.value = ""; } });
    }

    return <AuthenticatedLayout selected="GAD Import">
        <Head title="GAD Import" />
        <main className="reference-module-page gad-import-page">
            <div className="ref-breadcrumb"><div>Admin <span>/</span> <b>GAD Import</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
            <header className="ref-page-header"><div><h1>GAD participation import</h1><p>Upload participation by sex for activities across SLSU campuses.</p></div></header>

            {result && <div className="gad-import-notice success" role="status"><strong>Import finished</strong><span>{result.message}</span></div>}
            <section className="card gad-import-card">
                <header><div><h2>1. Choose a file</h2><p>Use a CSV or Excel workbook (.xlsx) with one header row.</p></div><button type="button" className="ref-export" onClick={downloadTemplate}>Download template</button></header>
                <div className="gad-import-format"><b>Required columns</b><code>campus, activity_name, activity_date, women_count, men_count</code><span>Dates should use YYYY-MM-DD. Campus names must match one of the six SLSU campuses.</span></div>
                <form onSubmit={submitFile} className="gad-import-upload">
                    <label htmlFor="gad-import-file">CSV or Excel file</label>
                    <input ref={fileInput} id="gad-import-file" type="file" accept=".csv,.xlsx,text/csv,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" onChange={(event) => setData("file", event.target.files?.[0] ?? null)} />
                    {errors.file && <p className="gad-import-error" role="alert">{errors.file}</p>}
                    <button className="activity-add-button" type="submit" disabled={!data.file || processing}>{processing ? "Reading file…" : "Preview rows"}</button>
                </form>
            </section>

            {preview ? <section className="card gad-import-card gad-import-preview">
                <header><div><h2>2. Review before saving</h2><p>{preview.fileName} · {preview.rows.length} rows checked</p></div><div className="gad-import-counts"><span className="valid">{preview.validCount} ready</span><span className="invalid">{preview.skippedCount} skipped</span></div></header>
                {preview.rows.length ? <div className="tracking-table-scroll"><table className="tracking-table"><thead><tr><th>Row</th><th>Campus</th><th>Activity</th><th>Date</th><th>Women</th><th>Men</th><th>Check</th></tr></thead><tbody>{preview.rows.map((row) => <tr key={row.row}><td>{row.row}</td><td>{row.campus || "—"}</td><td>{row.activity || "—"}</td><td>{row.date || "—"}</td><td>{row.women || "—"}</td><td>{row.men || "—"}</td><td><span className={`gad-import-row-status ${row.valid ? "valid" : "invalid"}`}>{row.valid ? "Ready" : row.message}</span></td></tr>)}</tbody></table></div> : <p className="gad-import-empty">No data rows were found. Add rows below the header and preview the file again.</p>}
                <footer><span>Rows marked skipped will not be saved.</span><button type="button" className="activity-add-button" disabled={!preview.validCount} onClick={() => router.post(route("gad-import.store"), {}, { preserveScroll: true })}>Confirm and save {preview.validCount} rows</button></footer>
            </section> : <section className="card gad-import-empty"><span className="gad-empty-mark">CSV</span><div><h2>Preview first, then save</h2><p>The system checks each row and flags invalid or duplicate entries before anything is added.</p></div></section>}
        </main>
    </AuthenticatedLayout>;
}
