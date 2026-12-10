import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head } from "@inertiajs/react";
import { useMemo, useState } from "react";

type CampusActivity = { id: number; campus: string; activity_date: string; participants: number };
type CampusMeasurement = { id: number; campus: string; measured_on: string; item_count: number; weight_grams: string | number };
type ComplianceAssessment = { id: number; campus: string; compliance_rate: number; status_note: string; created_at: string };

function exportCsv(rows: { campus: string; activities: number; participants: number; items: number; wasteKg: number; compliance: number | null }[]) {
    const data = [["Campus", "Activities", "Participants", "Items avoided", "Waste prevented (kg)", "Policy compliance (%)"], ...rows.map((row) => [row.campus, row.activities, row.participants, row.items, row.wasteKg.toFixed(2), row.compliance ?? "No assessment"] )];
    const csv = data.map((line) => line.map((value) => `"${String(value).replaceAll('"', '""')}"`).join(",")).join("\n");
    const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
    const link = document.createElement("a"); link.href = url; link.download = "campus-performance.csv"; link.click(); URL.revokeObjectURL(url);
}

export default function CampusPerformance({ auth, activities = [], measurements = [], compliance = [], campuses = [] }: { auth: any; activities: CampusActivity[]; measurements: CampusMeasurement[]; compliance: ComplianceAssessment[]; campuses: string[] }) {
    const [startDate, setStartDate] = useState("");
    const [endDate, setEndDate] = useState("");
    const stats = useMemo(() => campuses.map((campus) => {
        const campusActivities = activities.filter((record) => record.campus === campus && (!startDate || record.activity_date.slice(0, 10) >= startDate) && (!endDate || record.activity_date.slice(0, 10) <= endDate));
        const campusMeasurements = measurements.filter((record) => record.campus === campus && (!startDate || record.measured_on.slice(0, 10) >= startDate) && (!endDate || record.measured_on.slice(0, 10) <= endDate));
        const assessment = compliance.find((record) => record.campus === campus);
        return {
            campus,
            activities: campusActivities.length,
            participants: campusActivities.reduce((sum, record) => sum + Number(record.participants || 0), 0),
            items: campusMeasurements.reduce((sum, record) => sum + Number(record.item_count || 0), 0),
            wasteKg: campusMeasurements.reduce((sum, record) => sum + Number(record.weight_grams || 0), 0) / 1000,
            compliance: assessment ? Number(assessment.compliance_rate) : null,
            complianceNote: assessment?.status_note ?? "No assessment recorded",
        };
    }), [campuses, activities, measurements, compliance, startDate, endDate]);

    const ranked = [...stats].filter((campus) => campus.participants > 0).sort((a, b) => b.participants - a.participants);
    const maxParticipants = Math.max(1, ...stats.map((campus) => campus.participants));
    const hasData = stats.some((campus) => campus.activities || campus.items || campus.compliance !== null);

    return (
        <AuthenticatedLayout user={auth.user} selected="Campus Performance">
            <Head title="Campus Performance" />
            <main className="reference-module-page campus-performance-page">
                <div className="ref-breadcrumb"><div>Analytics <span>/</span> <b>Campus Performance</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="ref-page-header"><div><h1>Campus Performance</h1><p>Compare activity participation, plastic measurements, and policy compliance across SLSU campuses.</p></div><button type="button" className="ref-export" onClick={() => exportCsv(stats)}><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M12 4v11M7 11l5 5 5-5M5 20h14"/></svg>Export</button></header>

                <section className="campus-date-filter"><label>From<input type="date" value={startDate} onChange={(event) => setStartDate(event.target.value)} /></label><label>To<input type="date" value={endDate} onChange={(event) => setEndDate(event.target.value)} /></label><span>Activity and plastic measurements follow this date range. Compliance shows the latest assessment.</span></section>

                {hasData ? <>
                    {ranked.length > 0 && <section className="campus-highlights"><article className="card"><span>Top campus by participants</span><strong>{ranked[0].campus}</strong><small>{ranked[0].participants.toLocaleString()} participants</small></article><article className="card"><span>Lowest reporting campus</span><strong>{ranked[ranked.length - 1].campus}</strong><small>{ranked[ranked.length - 1].participants.toLocaleString()} participants</small></article></section>}
                    <section className="card ref-data-card campus-ranking-panel"><header><div><h2>Campus participation ranking</h2><p>Participant totals from activity records in the selected period</p></div></header><div className="campus-ranking-bars">{[...stats].sort((a, b) => b.participants - a.participants).map((campus) => <div key={campus.campus}><div><b>{campus.campus}</b><strong>{campus.participants.toLocaleString()}</strong></div><i><span style={{ width: `${(campus.participants / maxParticipants) * 100}%` }}/></i></div>)}</div></section>
                    <section className="card ref-data-card campus-table-panel"><header><div><h2>Campus comparison</h2><p>Summary across the six SLSU campuses</p></div></header><div className="tracking-table-scroll"><table className="tracking-table"><thead><tr><th>Campus</th><th>Activities</th><th>Participants</th><th>Items avoided</th><th>Waste prevented</th><th>Policy compliance</th></tr></thead><tbody>{stats.map((campus) => <tr key={campus.campus}><td><strong>{campus.campus}</strong></td><td>{campus.activities.toLocaleString()}</td><td>{campus.participants.toLocaleString()}</td><td>{campus.items.toLocaleString()}</td><td>{campus.wasteKg.toLocaleString(undefined, { maximumFractionDigits: 2 })} kg</td><td><span className={campus.compliance === null ? "campus-compliance-missing" : "campus-compliance-value"}>{campus.compliance === null ? "—" : `${campus.compliance}%`}</span><small className="campus-compliance-note">{campus.complianceNote}</small></td></tr>)}</tbody></table></div></section>
                </> : <section className="card campus-empty-state"><span>6</span><h2>No campus performance data yet</h2><p>Activity totals, plastic weights, and compliance scores will appear when campus records are added.</p></section>}
            </main>
        </AuthenticatedLayout>
    );
}
