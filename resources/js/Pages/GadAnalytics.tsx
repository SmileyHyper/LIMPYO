import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head } from "@inertiajs/react";
import { useMemo, useState } from "react";

type GadRecord = {
    id: number;
    campus: string;
    activity_name: string;
    activity_date: string;
    participants: number | null;
    women_count: number | null;
    men_count: number | null;
    status?: string;
    estimated_plastic_weight_grams?: number | string | null;
};

function downloadCsv(records: GadRecord[]) {
    const lines = [["Campus", "Activity", "Date", "Women", "Men", "Total participants"], ...records.map((record) => [record.campus, record.activity_name, record.activity_date.slice(0, 10), record.women_count ?? "Sex not recorded", record.men_count ?? "Sex not recorded", record.participants ?? 0])];
    const csv = lines.map((line) => line.map((value) => `"${String(value).replaceAll('"', '""')}"`).join(",")).join("\n");
    const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
    const link = document.createElement("a");
    link.href = url;
    link.download = "gad-participation.csv";
    link.click();
    URL.revokeObjectURL(url);
}

export default function GadAnalytics({ auth, records = [], campuses = [] }: { auth: any; records: GadRecord[]; campuses: string[] }) {
    const [campusFilter, setCampusFilter] = useState("All campuses");
    const [startDate, setStartDate] = useState("");
    const [endDate, setEndDate] = useState("");

    const filteredRecords = useMemo(() => records.filter((record) => {
        const date = record.activity_date.slice(0, 10);
        return (campusFilter === "All campuses" || record.campus === campusFilter)
            && (!startDate || date >= startDate)
            && (!endDate || date <= endDate);
    }), [records, campusFilter, startDate, endDate]);

    const sexRecordedRecords = filteredRecords.filter((record) => record.women_count !== null && record.men_count !== null);
    const women = sexRecordedRecords.reduce((total, record) => total + Number(record.women_count), 0);
    const men = sexRecordedRecords.reduce((total, record) => total + Number(record.men_count), 0);
    const sexRecordedParticipants = women + men;
    const participants = filteredRecords.reduce((total, record) => total + Number(record.participants ?? 0), 0);
    const sexNotRecorded = filteredRecords.filter((record) => record.women_count === null || record.men_count === null).reduce((total, record) => total + Number(record.participants ?? 0), 0);
    const womenPercent = sexRecordedParticipants ? Math.round((women / sexRecordedParticipants) * 100) : 0;
    const allocatedPlasticGrams = sexRecordedRecords.reduce((totals, record) => {
        if (record.status !== "Completed" || record.estimated_plastic_weight_grams == null) return totals;
        const womenCount = Number(record.women_count);
        const menCount = Number(record.men_count);
        const total = womenCount + menCount;
        if (total <= 0) return totals;
        const weight = Number(record.estimated_plastic_weight_grams);
        totals.women += weight * womenCount / total;
        totals.men += weight * menCount / total;
        return totals;
    }, { women: 0, men: 0 });
    const campusBreakdown = campuses.map((campus) => {
        const campusRecords = sexRecordedRecords.filter((record) => record.campus === campus);
        const womenCount = campusRecords.reduce((total, record) => total + Number(record.women_count), 0);
        const menCount = campusRecords.reduce((total, record) => total + Number(record.men_count), 0);
        return { campus, women: womenCount, men: menCount, total: womenCount + menCount };
    }).filter((campus) => campus.total > 0);
    const maxCampusTotal = Math.max(1, ...campusBreakdown.map((campus) => campus.total));

    const activityBreakdown = Object.values(filteredRecords.reduce<Record<string, { name: string; women: number; men: number; total: number; sexNotRecorded: number }>>((summary, record) => {
        const key = record.activity_name.trim().toLowerCase();
        summary[key] ??= { name: record.activity_name, women: 0, men: 0, total: 0, sexNotRecorded: 0 };
        summary[key].total += Number(record.participants ?? 0);
        if (record.women_count === null || record.men_count === null) {
            summary[key].sexNotRecorded += Number(record.participants ?? 0);
        } else {
            summary[key].women += Number(record.women_count);
            summary[key].men += Number(record.men_count);
        }
        return summary;
    }, {})).sort((a, b) => b.total - a.total);

    return (
        <AuthenticatedLayout user={auth.user} selected="GAD Analytics">
            <Head title="GAD Analytics" />
            <main className="reference-module-page gad-analytics-page">
                <div className="ref-breadcrumb"><div>Analytics <span>/</span> <b>GAD Analytics</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="ref-page-header"><div><h1>GAD Analytics</h1><p>See who is taking part in university activities by sex, campus, and activity.</p></div><button type="button" className="ref-export" onClick={() => downloadCsv(filteredRecords)} disabled={!filteredRecords.length}><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M12 4v11M7 11l5 5 5-5M5 20h14"/></svg>Export</button></header>

                <section className="gad-filter-bar" aria-label="Filter GAD participation">
                    <label>Campus<select value={campusFilter} onChange={(event) => setCampusFilter(event.target.value)}><option>All campuses</option>{campuses.map((campus) => <option key={campus}>{campus}</option>)}</select></label>
                    <label>From<input type="date" value={startDate} onChange={(event) => setStartDate(event.target.value)} /></label>
                    <label>To<input type="date" value={endDate} onChange={(event) => setEndDate(event.target.value)} /></label>
                    <span>{filteredRecords.length} {filteredRecords.length === 1 ? "record" : "records"}</span>
                </section>

                <section className="ref-summary-grid gad-summary-grid" aria-label="Participation summary">
                    <article className="ref-summary-primary"><span>Total participants</span><strong>{participants.toLocaleString()}</strong><small>Includes activities with sex not recorded</small></article>
                    <article><span>Women</span><strong className="gad-women-value">{women.toLocaleString()}</strong><small>{sexRecordedParticipants ? `${womenPercent}% of recorded sex counts` : "No women counts recorded yet"}</small></article>
                    <article><span>Men</span><strong className="gad-men-value">{men.toLocaleString()}</strong><small>{sexRecordedParticipants ? `${100 - womenPercent}% of recorded sex counts` : "No men counts recorded yet"}</small></article>
                    <article><span>Sex not recorded</span><strong>{sexNotRecorded.toLocaleString()}</strong><small>Existing totals without a women/men split</small></article>
                </section>

                {filteredRecords.length ? <>
                    <section className="gad-chart-grid">
                        <article className="card gad-panel gad-sex-panel"><header><div><h2>Participation by sex</h2><p>Only recorded women and men counts are included</p></div></header>{sexRecordedParticipants ? <><div className="gad-donut-layout"><div className="gad-donut" style={{ background: `conic-gradient(#7046ad 0 ${womenPercent}%, #2877bd ${womenPercent}% 100%)` }}><div><strong>{sexRecordedParticipants.toLocaleString()}</strong><span>recorded</span></div></div><div className="gad-legend"><div><span className="gad-legend-dot women"/><div><b>Women</b><small>{women.toLocaleString()} · {womenPercent}%</small><small className="gad-weight-estimate">{(allocatedPlasticGrams.women / 1000).toLocaleString(undefined, { minimumFractionDigits: 1, maximumFractionDigits: 1 })} kg est.</small></div></div><div><span className="gad-legend-dot men"/><div><b>Men</b><small>{men.toLocaleString()} · {100 - womenPercent}%</small><small className="gad-weight-estimate">{(allocatedPlasticGrams.men / 1000).toLocaleString(undefined, { minimumFractionDigits: 1, maximumFractionDigits: 1 })} kg est.</small></div></div></div></div><p className="gad-estimate-note">Estimated share, allocated by participant count.</p></> : <p className="gad-no-sex-data">No activity has recorded women and men counts yet.</p>}</article>
                        <article className="card gad-panel gad-campus-panel"><header><div><h2>Participants by campus</h2><p>Women and men recorded at each campus</p></div></header><div className="gad-campus-bars">{campusBreakdown.map((campus) => <div className="gad-campus-bar-row" key={campus.campus}><div><b>{campus.campus}</b><span>{campus.total.toLocaleString()}</span></div><div className="gad-bar-track"><i className="women" style={{ width: `${(campus.women / maxCampusTotal) * 100}%` }}/><i className="men" style={{ width: `${(campus.men / maxCampusTotal) * 100}%` }}/></div></div>)}</div><div className="gad-bar-legend"><span><i className="women"/>Women</span><span><i className="men"/>Men</span></div></article>
                    </section>
                    <section className="card ref-data-card gad-activity-panel"><header><div><h2>Participation by activity</h2><p>{activityBreakdown.length} activities in the selected period</p></div></header><div className="tracking-table-scroll"><table className="tracking-table"><thead><tr><th>Activity</th><th>Women</th><th>Men</th><th>Sex not recorded</th><th>Total participants</th></tr></thead><tbody>{activityBreakdown.map((activity) => <tr key={activity.name}><td><strong>{activity.name}</strong></td><td>{activity.women.toLocaleString()}</td><td>{activity.men.toLocaleString()}</td><td>{activity.sexNotRecorded.toLocaleString()}</td><td><strong>{activity.total.toLocaleString()}</strong></td></tr>)}</tbody></table></div></section>
                </> : <section className="card gad-empty-state"><span className="gad-empty-mark">GAD</span><h2>{records.length ? "No records match these filters" : "No GAD participation data yet"}</h2><p>{records.length ? "Change the campus or date range to see participation records." : "Women and men totals will appear here after participation data has been imported."}</p></section>}
            </main>
        </AuthenticatedLayout>
    );
}
