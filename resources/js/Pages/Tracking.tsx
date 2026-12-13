import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head, useForm } from "@inertiajs/react";
import { CSSProperties, FormEvent, useMemo, useState } from "react";
import campusImage from "../assets/slsu-campus.png";

type Measurement = {
    id: number;
    item_name: string;
    campus: string;
    item_count: number;
    weight_grams: string | number;
    measured_on: string;
    activity: { id: number; name: string } | null;
};

type PlasticRate = { item_name: string; grams_per_item: string | number; items_per_participant: number };
type PlasticRateForm = { item_name: string; grams_per_item: string; items_per_participant: string };

function exportMeasurements(rows: Measurement[]) {
    const csv = [["Activity", "Plastic item", "Campus", "Estimated items", "Estimated weight (g)", "Activity date"], ...rows.map((row) => [row.activity?.name || "Not linked", row.item_name, row.campus, row.item_count, row.weight_grams, row.measured_on])]
        .map((line) => line.map((cell) => `"${String(cell).replaceAll('"', '""')}"`).join(",")).join("\n");
    const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
    const link = document.createElement("a");
    link.href = url;
    link.download = "plastic-weight-records.csv";
    link.click();
    URL.revokeObjectURL(url);
}

export default function Tracking({ auth, measurements = [], plasticRates = [], campuses = [] }: { auth: any; measurements: Measurement[]; plasticRates: PlasticRate[]; campuses: string[] }) {
    const [campusFilter, setCampusFilter] = useState("All campuses");
    const [dateFilter, setDateFilter] = useState("");
    const [activityFilter, setActivityFilter] = useState("All activities");
    const weightSettingForm = useForm<{ rates: PlasticRateForm[] }>({
        rates: plasticRates.map((rate) => ({
            item_name: rate.item_name,
            grams_per_item: String(rate.grams_per_item ?? "0"),
            items_per_participant: String(rate.items_per_participant ?? 0),
        })),
    });

    const visibleMeasurements = useMemo(() => measurements.filter((row) =>
        (campusFilter === "All campuses" || row.campus === campusFilter) &&
        (activityFilter === "All activities" || String(row.activity?.id) === activityFilter) &&
        (!dateFilter || row.measured_on.slice(0, 10) === dateFilter),
    ), [measurements, campusFilter, dateFilter, activityFilter]);
    const activityOptions = Array.from(new Map(measurements.filter(row => row.activity).map(row => [row.activity!.id, { id: row.activity!.id, name: row.activity!.name, campus: row.campus, date: row.measured_on }])).values());
    const estimatedWeightGrams = visibleMeasurements.reduce((total, row) => total + Number(row.weight_grams || 0), 0);
    const estimatedItemCount = visibleMeasurements.reduce((total, row) => total + Number(row.item_count || 0), 0);

    function submitRates(event: FormEvent) {
        event.preventDefault();
        weightSettingForm.post(route("tracking.plastic-weight-rates.store"), { preserveScroll: true });
    }

    function updateRate(index: number, field: "grams_per_item" | "items_per_participant", value: string) {
        weightSettingForm.setData("rates", weightSettingForm.data.rates.map((rate, rateIndex) => rateIndex === index ? { ...rate, [field]: value } : rate));
    }

    return (
        <AuthenticatedLayout user={auth.user} selected="Single-Use Item Tracking">
            <Head title="Single-Use Item Tracking" />
            <main className="reference-module-page tracking-page">
                <div className="ref-breadcrumb"><div>Monitoring <span>/</span> <b>Single-Use Item Tracking</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="ref-page-header">
                    <div><h1>Single-Use Plastic Weight Tracking</h1><p>Estimated plastic items and weights recorded by completed activities, based on the settings below.</p></div>
                    <div className="tracking-actions"><button type="button" className="ref-export" onClick={() => exportMeasurements(visibleMeasurements)} disabled={!visibleMeasurements.length}>Export</button></div>
                </header>

                <section className="ref-summary-grid tracking-summary-grid" aria-label="Plastic estimate summary" style={{ "--tracking-campus": `url(${campusImage})` } as CSSProperties}>
                    <article className="ref-summary-primary"><span>Estimated plastic weight</span><strong>{(estimatedWeightGrams / 1000).toLocaleString(undefined, { maximumFractionDigits: 2 })} kg</strong><small>{estimatedWeightGrams.toLocaleString(undefined, { maximumFractionDigits: 3 })} grams estimated</small></article>
                    <article><span>Estimated items</span><strong>{estimatedItemCount.toLocaleString()}</strong><small>From completed activities</small></article>
                </section>

                <section className="card ref-data-card tracking-data-card">
                    <header className="tracking-table-header"><div><h2>Estimated plastic records</h2><p>Automatically calculated from completed activities</p></div><div className="tracking-filters"><select aria-label="Filter by activity" value={activityFilter} onChange={(event) => setActivityFilter(event.target.value)}><option value="All activities">All activities</option>{activityOptions.map((activity) => <option key={activity.id} value={activity.id}>{activity.name} · {activity.campus} · {activity.date}</option>)}</select><select aria-label="Filter by campus" value={campusFilter} onChange={(event) => setCampusFilter(event.target.value)}><option>All campuses</option>{campuses.map((campus) => <option key={campus}>{campus}</option>)}</select><input aria-label="Filter by activity date" type="date" value={dateFilter} onChange={(event) => setDateFilter(event.target.value)} /></div></header>
                    {visibleMeasurements.length ? <div className="tracking-table-scroll"><table className="tracking-table"><thead><tr><th>Activity</th><th>Plastic item</th><th>Campus</th><th>Estimated items</th><th>Estimated weight</th><th>Activity date</th></tr></thead><tbody>{visibleMeasurements.map((row) => <tr key={row.id}><td><strong>{row.activity?.name || "—"}</strong></td><td><strong>{row.item_name}</strong></td><td>{row.campus}</td><td>{Number(row.item_count).toLocaleString()}</td><td><strong>{Number(row.weight_grams).toLocaleString(undefined, { maximumFractionDigits: 3 })} g</strong></td><td>{new Date(`${row.measured_on.slice(0, 10)}T00:00:00`).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" })}</td></tr>)}</tbody></table></div> : <div className="tracking-empty-state"><span className="tracking-empty-icon">g</span><strong>{measurements.length ? "No estimates match these filters" : "No plastic estimates yet"}</strong><p>{measurements.length ? "Try a different activity, campus or date." : "Add plastic selections to an activity, then mark it Completed to generate estimates."}</p></div>}
                </section>

                <section className="card plastic-weight-setting">
                    <div className="tracking-section-heading"><div><h2>Plastic Weight Setting</h2><p>Set the average weight and expected number per participant for each plastic type.</p></div></div>
                    <form onSubmit={submitRates}>
                        <div className="tracking-table-scroll"><table className="tracking-table plastic-rates-table"><thead><tr><th>Plastic type</th><th>Grams per item</th><th>Items per participant</th></tr></thead><tbody>{weightSettingForm.data.rates.map((rate, index) => <tr key={rate.item_name}><td><strong>{rate.item_name}</strong></td><td><label className="plastic-rate-input"><input aria-label={`${rate.item_name} grams per item`} type="number" min="0" step="0.001" placeholder="e.g. 12.5" value={rate.grams_per_item} onChange={(event) => updateRate(index, "grams_per_item", event.target.value)} /> g</label>{weightSettingForm.errors[`rates.${index}.grams_per_item`] && <small className="tracking-field-error">{weightSettingForm.errors[`rates.${index}.grams_per_item`]}</small>}</td><td><label className="plastic-rate-input"><input aria-label={`${rate.item_name} items per participant`} type="number" min="0" step="1" placeholder="e.g. 2" value={rate.items_per_participant} onChange={(event) => updateRate(index, "items_per_participant", event.target.value)} /> items</label>{weightSettingForm.errors[`rates.${index}.items_per_participant`] && <small className="tracking-field-error">{weightSettingForm.errors[`rates.${index}.items_per_participant`]}</small>}</td></tr>)}</tbody></table></div>
                        <div className="plastic-rates-footer"><p>Rate changes apply when activities are completed. Completed estimates keep the rates recorded at completion.</p><button type="submit" className="activity-add-button" disabled={weightSettingForm.processing}>{weightSettingForm.processing ? "Saving…" : "Save settings"}</button></div>
                    </form>
                </section>
            </main>
        </AuthenticatedLayout>
    );
}
