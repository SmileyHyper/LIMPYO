import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head } from "@inertiajs/react";
import { useMemo, useState } from "react";

type ReportType = "activities" | "items" | "compliance" | "environmental" | "gad";
type ReportRow = { values: (string | number)[] };

const reportNames: Record<ReportType, string> = {
    activities: "Activities",
    items: "Single-use items avoided",
    compliance: "Policy compliance",
    environmental: "Environmental impact",
    gad: "GAD participation",
};

function escapeXml(value: string | number) {
    return String(value).replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll('"', "&quot;").replaceAll("'", "&apos;");
}

function downloadExcel(title: string, columns: string[], rows: ReportRow[]) {
    const tableRows = [columns, ...rows.map((row) => row.values)];
    const xmlRows = tableRows.map((row) => `<Row>${row.map((value) => `<Cell><Data ss:Type="${typeof value === "number" ? "Number" : "String"}">${escapeXml(value)}</Data></Cell>`).join("")}</Row>`).join("");
    const workbook = `<?xml version="1.0"?><Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet"><Worksheet ss:Name="${escapeXml(title.slice(0, 31))}"><Table>${xmlRows}</Table></Worksheet></Workbook>`;
    const url = URL.createObjectURL(new Blob([workbook], { type: "application/vnd.ms-excel;charset=utf-8" }));
    const link = document.createElement("a");
    link.href = url;
    link.download = `${title.toLowerCase().replaceAll(/[^a-z0-9]+/g, "-")}.xls`;
    link.click();
    URL.revokeObjectURL(url);
}

export default function Reports({ auth, activities = [], measurements = [], compliance = [], gadRecords = [], campuses = [] }: { auth: any; activities: any[]; measurements: any[]; compliance: any[]; gadRecords: any[]; campuses: string[] }) {
    const [reportType, setReportType] = useState<ReportType>("activities");
    const [campusFilter, setCampusFilter] = useState("All campuses");
    const [startDate, setStartDate] = useState("");
    const [endDate, setEndDate] = useState("");
    const [format, setFormat] = useState("pdf");

    const columns = useMemo(() => {
        switch (reportType) {
            case "activities": return ["Activity", "Campus", "Date", "Participants", "Status"];
            case "items": return ["Activity", "Plastic item", "Campus", "Date", "Estimated items", "Estimated weight (g)"];
            case "compliance": return ["Campus", "Compliance rate (%)", "Assessment note"];
            case "environmental": return ["Activity", "Plastic item", "Campus", "Date", "Estimated items", "Estimated waste weight (kg)"];
            case "gad": return ["Activity", "Campus", "Date", "Women", "Men", "Total participants"];
        }
    }, [reportType]);

    const rows = useMemo<ReportRow[]>(() => {
        const inRange = (date: string) => {
            const value = String(date).slice(0, 10);
            return (!startDate || value >= startDate) && (!endDate || value <= endDate);
        };
        const inCampus = (campus: string) => campusFilter === "All campuses" || campus === campusFilter;
        switch (reportType) {
            case "activities": return activities.filter((row) => inCampus(row.campus) && inRange(row.activity_date)).map((row) => ({ values: [row.name, row.campus, String(row.activity_date).slice(0, 10), Number(row.participants), row.status] }));
            case "items": return measurements.filter((row) => inCampus(row.campus) && inRange(row.measured_on)).map((row) => ({ values: [row.activity?.name || "—", row.item_name, row.campus, String(row.measured_on).slice(0, 10), Number(row.item_count), Number(row.weight_grams)] }));
            case "compliance": return compliance.filter((row) => inCampus(row.campus)).map((row) => ({ values: [row.campus, Number(row.compliance_rate), row.status_note] }));
            case "environmental": return measurements.filter((row) => inCampus(row.campus) && inRange(row.measured_on)).map((row) => ({ values: [row.activity?.name || "—", row.item_name, row.campus, String(row.measured_on).slice(0, 10), Number(row.item_count), Number(row.weight_grams) / 1000] }));
            case "gad": return gadRecords.filter((row) => inCampus(row.campus) && inRange(row.activity_date)).map((row) => ({ values: [row.activity_name, row.campus, String(row.activity_date).slice(0, 10), Number(row.women_count), Number(row.men_count), Number(row.women_count) + Number(row.men_count)] }));
        }
    }, [reportType, activities, measurements, compliance, gadRecords, campusFilter, startDate, endDate]);

    const reportTitle = `${reportNames[reportType]} report`;

    function downloadReport() {
        if (format === "excel") {
            downloadExcel(reportTitle, columns, rows);
            return;
        }
        const originalTitle = document.title;
        document.title = reportTitle;
        window.print();
        document.title = originalTitle;
    }

    return (
        <AuthenticatedLayout user={auth.user} selected="Reports">
            <Head title="Reports" />
            <main className="reference-module-page reports-page">
                <div className="ref-breadcrumb"><div>Analytics <span>/</span> <b>Reports</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="ref-page-header"><div><h1>Reports</h1><p>Choose what you want to review and download a clear summary.</p></div></header>
                <section className="card reports-builder">
                    <header><div><h2>Build a report</h2><p>Select a report and narrow it to the campus and dates you need.</p></div></header>
                    <div className="reports-form-grid">
                        <label>Report type<select value={reportType} onChange={(event) => setReportType(event.target.value as ReportType)}>{Object.entries(reportNames).map(([value, label]) => <option value={value} key={value}>{label}</option>)}</select></label>
                        <label>Campus<select value={campusFilter} onChange={(event) => setCampusFilter(event.target.value)}><option>All campuses</option>{campuses.map((campus) => <option key={campus}>{campus}</option>)}</select></label>
                        <label>Start date<input type="date" value={startDate} onChange={(event) => setStartDate(event.target.value)} /></label>
                        <label>End date<input type="date" value={endDate} onChange={(event) => setEndDate(event.target.value)} /></label>
                        <label>Download format<select value={format} onChange={(event) => setFormat(event.target.value)}><option value="pdf">PDF</option><option value="excel">Excel</option></select></label>
                    </div>
                </section>

                <section className="card ref-data-card reports-preview" id="report-preview">
                    <header><div><h2>{reportTitle} preview</h2><p>{campusFilter} · {startDate || "All dates"}{endDate ? ` to ${endDate}` : ""} · {rows.length} rows</p></div><span className="ref-period">Preview</span></header>
                    {rows.length ? <div className="tracking-table-scroll"><table className="tracking-table"><thead><tr>{columns.map((column) => <th key={column}>{column}</th>)}</tr></thead><tbody>{rows.slice(0, 100).map((row, index) => <tr key={index}>{row.values.map((value, cellIndex) => <td key={cellIndex}>{typeof value === "number" ? value.toLocaleString(undefined, { maximumFractionDigits: 2 }) : value}</td>)}</tr>)}</tbody></table>{rows.length > 100 && <p className="reports-truncated-note">Showing the first 100 rows. Download includes all {rows.length} rows.</p>}</div> : <div className="reports-empty"><strong>No records for this selection</strong><p>Try a different date range or campus, or choose another report type.</p></div>}
                    <footer className="reports-download-row"><span>Download the current preview as {format === "pdf" ? "a PDF" : "an Excel file"}.</span><button type="button" className="activity-add-button" onClick={downloadReport} disabled={!rows.length}>Download report</button></footer>
                </section>
            </main>
        </AuthenticatedLayout>
    );
}
