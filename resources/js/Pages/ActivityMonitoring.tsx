import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head, router, useForm } from "@inertiajs/react";
import { useEffect, useState, type ReactNode } from "react";

type IconName = "activity" | "calendar" | "check" | "close" | "leaf" | "mail" | "recycle" | "shield";

const paths: Record<IconName, ReactNode> = {
    activity: <><path d="M4 19V5m0 14h16"/><path d="m7 15 3-4 3 2 5-7"/></>,
    calendar: <><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></>,
    check: <path d="m5 12 4 4L19 6"/>,
    close: <path d="m6 6 12 12M18 6 6 18"/>,
    leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
    mail: <><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></>,
    recycle: <><path d="m7 19-3-5 3-5m-3 5h7"/><path d="m9 5 3-2 4 3-2 3"/><path d="m18 9 3 5-3 5h-5"/></>,
    shield: <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/>,
};

function Icon({ name, size = 20 }: { name: IconName; size?: number }) {
    return <svg aria-hidden="true" width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
    return <article className="card kpi"><div className={`kpi-icon ${tone}`}><Icon name={icon} size={23}/></div><div><span>{label}</span><strong>{value}</strong></div></article>;
}

function StatusBadge({ value }: { value: string }) {
    return <span className={`status-badge ${value.toLowerCase().replace(" ", "-")}`}>{value}</span>;
}

function FieldError({ id, message }: { id: string; message?: string }) {
    return message ? <p className="activity-field-error" id={id} role="alert">{message}</p> : null;
}

const plasticTypes = ["Plastic water bottles", "Plastic cups", "Plastic straws", "Plastic stirrers", "Bread wrappers", "Snack wrappers", "Coffee sachets", "Plastic lids", "Styrofoam boxes", "Plastic food containers", "Plastic plates", "Plastic utensils", "Sando bags", "Plastic food bags", "Condiment sachets", "Plastic cling wraps"];
type PlasticRate = { item_name: string; grams_per_item: string | number; items_per_participant: number };

function initialPlasticItems(rates: PlasticRate[], participants = 0) {
    return plasticTypes.map(item_name => {
        const rate = rates.find(value => value.item_name === item_name);
        const itemsPerParticipant = Number(rate?.items_per_participant || 0);
        return { item_name, included: itemsPerParticipant > 0, item_count: String(itemsPerParticipant * participants), auto_calculated: true };
    });
}

export default function ActivityMonitoring({ auth, activities, plasticRates = [] }: { auth: any; activities: any[]; plasticRates: PlasticRate[] }) {
    const [search, setSearch] = useState("");
    const [statusFilter, setStatusFilter] = useState("All statuses");
    const [isAdding, setIsAdding] = useState(false);
    const [notes, setNotes] = useState("");
    const [editingActivity, setEditingActivity] = useState<number | null>(null);
    const { data, setData, post, put, processing, reset, errors } = useForm({
        name: "",
        campus: "Main Campus",
        activity_date: new Date().toISOString().split("T")[0],
        women_count: "0",
        men_count: "0",
        status: "Scheduled",
        plastic_items: initialPlasticItems(plasticRates),
    });

    const filteredActivities = activities.filter((activity) => {
        const query = search.toLowerCase();
        const matchesSearch = activity.name.toLowerCase().includes(query) || activity.campus.toLowerCase().includes(query);
        const matchesStatus = statusFilter === "All statuses" || activity.status === statusFilter;
        return matchesSearch && matchesStatus;
    });
    const completedCount = activities.filter(activity => activity.status === "Completed").length;
    const reviewCount = activities.filter(activity => activity.status === "In review").length;
    const scheduledCount = activities.filter(activity => activity.status === "Scheduled").length;
    const totalParticipants = activities.reduce((total, activity) => total + Number(activity.participants || 0), 0);
    const womenCount = data.women_count === "" ? null : Number(data.women_count);
    const menCount = data.men_count === "" ? null : Number(data.men_count);
    const editingRecord = activities.find((activity) => activity.id === editingActivity);
    const editingLegacyRecord = editingRecord && editingRecord.women_count === null && editingRecord.men_count === null;
    const legacySexNotRecorded = Boolean(editingLegacyRecord && womenCount === null && menCount === null);
    const totalCount = legacySexNotRecorded
        ? Number(editingRecord.participants || 0)
        : Number(data.women_count || 0) + Number(data.men_count || 0);
    const formatDate = (date: string) => {
        const [year, month, day] = date.split("-").map(Number);
        return new Date(year, month - 1, day).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" });
    };
    const today = formatDate(new Date().toISOString().slice(0, 10));
    const todayActivities = activities.filter(activity => formatDate(activity.activity_date) === today);
    const exportActivities = () => {
        const csv = [["Activity", "Campus", "Date", "Participants", "Women", "Men", "Plastic used", "Status"], ...filteredActivities.map(activity => [activity.name, activity.campus, activity.activity_date, String(activity.participants ?? 0), activity.women_count ?? "Sex not recorded", activity.men_count ?? "Sex not recorded", plasticSummary(activity), activity.status])]
            .map(row => row.map(value => `"${value.replaceAll('"', '""')}"`).join(",")).join("\n");
        const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
        const link = document.createElement("a"); link.href = url; link.download = "limpyo-activities.csv"; link.click(); URL.revokeObjectURL(url);
    };

    const plasticSummary = (activity: any) => {
        if (activity.status !== "Completed") return "Recorded when completed";
        const rows = (activity.plastic_measurements || []).filter((row: any) => row.included && Number(row.item_count) > 0);
        const items = rows.reduce((sum: number, row: any) => sum + Number(row.item_count), 0);
        const grams = rows.reduce((sum: number, row: any) => sum + Number(row.weight_grams), 0);
        return `${items.toLocaleString()} items · ${(grams / 1000).toLocaleString(undefined, { maximumFractionDigits: 2 })} kg`;
    };

    const changeParticipants = (field: "women_count" | "men_count", value: string) => {
        const nextWomen = field === "women_count" ? value : data.women_count;
        const nextMen = field === "men_count" ? value : data.men_count;
        const total = Number(nextWomen || 0) + Number(nextMen || 0);
        setData(field, value);
        setData("plastic_items", data.plastic_items.map(item => item.auto_calculated
            ? { ...item, item_count: String(Number(plasticRates.find(rate => rate.item_name === item.item_name)?.items_per_participant || 0) * total) }
            : item));
    };

    const plasticWeight = (itemName: string, itemCount: number) => {
        const saved = editingRecord?.plastic_measurements?.find((row: any) => row.item_name === itemName);
        const gramsPerItem = saved?.grams_per_item !== null && saved?.grams_per_item !== undefined
            ? Number(saved.grams_per_item)
            : Number(plasticRates.find(rate => rate.item_name === itemName)?.grams_per_item || 0);
        return itemCount * gramsPerItem;
    };

    const startAdd = () => {
        reset();
        setData("plastic_items", initialPlasticItems(plasticRates, 0));
        setEditingActivity(null);
        setNotes("");
        setIsAdding(true);
    };

    useEffect(() => {
        if (!isAdding) return;
        const onKeyDown = (event: KeyboardEvent) => {
            if (event.key === "Escape") setIsAdding(false);
        };
        window.addEventListener("keydown", onKeyDown);
        return () => window.removeEventListener("keydown", onKeyDown);
    }, [isAdding]);

    useEffect(() => {
        const currentUrl = new URL(window.location.href);
        if (currentUrl.searchParams.get("add") !== "1") return;
        setIsAdding(true);
        currentUrl.searchParams.delete("add");
        window.history.replaceState({}, "", `${currentUrl.pathname}${currentUrl.search}${currentUrl.hash}`);
    }, []);

    const submit = (event: React.FormEvent) => {
        event.preventDefault();
        const options = {
            onSuccess: () => {
                setIsAdding(false);
                setEditingActivity(null);
                setNotes("");
                reset();
            },
        };
        if (editingActivity !== null) put(route("activities.update", editingActivity), options);
        else post(route("activities.store"), options);
    };

    const closeForm = () => {
        setIsAdding(false);
        setEditingActivity(null);
        setNotes("");
        reset();
    };

    const startEdit = (activity: any) => {
        setEditingActivity(activity.id);
        const existingRows = activity.plastic_measurements || [];
        const total = Number(activity.participants || 0);
        const initial = initialPlasticItems(plasticRates, total).map(item => {
            const saved = existingRows.find((row: any) => row.item_name === item.item_name);
            return saved ? { ...item, included: Boolean(saved.included), item_count: String(saved.item_count), auto_calculated: Boolean(saved.auto_calculated) } : item;
        });
        setData({ name: activity.name, campus: activity.campus, activity_date: activity.activity_date, women_count: activity.women_count === null ? "" : String(activity.women_count), men_count: activity.men_count === null ? "" : String(activity.men_count), status: activity.status, plastic_items: initial });
        setIsAdding(true);
    };

    return (
        <AuthenticatedLayout selected="Activity Monitoring">
            <Head title="Activity Monitoring" />
            <div className="activity-page">
                <div className="activity-breadcrumb"><div><span>Monitoring</span><b>/</b><strong>Activity Monitoring</strong></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="activity-page-header">
                    <div className="activity-page-title">
                        <div>
                            <h1>Activity Monitoring</h1>
                            <p>Track program activities and participation across SLSU campuses.</p>
                        </div>
                    </div>
                    <div className="activity-page-actions"><button type="button" onClick={exportActivities} className="activity-export-button"><Icon name="recycle" size={16}/> Export</button><button type="button" onClick={startAdd} className="activity-add-button"><span aria-hidden="true">+</span> Add activity</button></div>
                </header>

                <section className="activity-summary-grid" aria-label="Activity summary">
                    <article className="activity-summary-card activity-summary-primary"><span>Total activities</span><strong>{activities.length}</strong><small>{totalParticipants.toLocaleString()} participants in total</small></article>
                    <article className="activity-summary-card"><span><i className="activity-status-dot scheduled"/>Scheduled</span><strong>{scheduledCount}</strong><small>{scheduledCount === activities.length ? "Both set for today" : `${scheduledCount} upcoming activities`}</small></article>
                    <article className="activity-summary-card"><span><i className="activity-status-dot in-review"/>In review</span><strong>{reviewCount}</strong><small>{reviewCount ? "Needs your attention" : "Nothing awaiting review"}</small></article>
                    <article className="activity-summary-card"><span><i className="activity-status-dot completed"/>Completed</span><strong>{completedCount}</strong><small>{completedCount} of {activities.length} activities</small></article>
                </section>

                <div className="activity-dashboard-grid"><article className="card module-card activity-table-card">
                    <div className="activity-table-toolbar">
                        <div className="activity-filter-tabs" role="tablist" aria-label="Filter activities by status">{[["All statuses", "All", activities.length], ["Scheduled", "Scheduled", scheduledCount], ["In review", "In review", reviewCount], ["Completed", "Completed", completedCount]].map(([value, label, count]) => <button key={value} role="tab" aria-selected={statusFilter === value} className={statusFilter === value ? "active" : ""} onClick={() => setStatusFilter(value as string)}>{label}<span>{count}</span></button>)}</div>
                        <div className="activity-table-filters">
                            <label className="sr-only" htmlFor="activity-search">Search activities or campus</label>
                            <input id="activity-search" value={search} onChange={(event) => setSearch(event.target.value)} placeholder="Search activities or campus" />
                        </div>
                    </div>
                    <div className="data-table-wrap">
                        <table className="data-table activity-data-table">
                            <thead>
                                <tr><th>Activity</th><th>Date</th><th>Participants</th><th>Plastic used</th><th>Status</th><th className="text-right">Action</th></tr>
                            </thead>
                            <tbody>
                                {filteredActivities.map((activity) => (
                                    <tr key={activity.id}>
                                        <td><div className="activity-table-name"><span>{activity.name.slice(0, 1).toUpperCase()}</span><div><b>{activity.name}</b><small>{activity.campus}</small></div></div></td>
                                        <td><b>{formatDate(activity.activity_date)}</b>{formatDate(activity.activity_date) === today && <small className="activity-today-label">Today</small>}</td>
                                        <td className="activity-participant-number"><strong>{Number(activity.participants || 0).toLocaleString()} participants</strong><small>{activity.women_count === null || activity.men_count === null ? "Sex not recorded" : `${Number(activity.women_count).toLocaleString()} women, ${Number(activity.men_count).toLocaleString()} men`}</small></td>
                                        <td><strong>{plasticSummary(activity)}</strong>{activity.status === "Completed" && <small>Estimated</small>}</td>
                                        <td><StatusBadge value={activity.status}/></td>
                                        <td className="text-right"><div className="activity-row-actions"><button type="button" className="activity-view-button" onClick={() => startEdit(activity)}>Edit</button><button type="button" className="activity-delete-button" onClick={() => { if (window.confirm(`Delete “${activity.name}”? This cannot be undone.`)) router.delete(route("activities.destroy", activity.id), { preserveScroll: true }); }}>Delete</button></div></td>
                                    </tr>
                                ))}
                                {activities.length === 0 && (
                                    <tr><td colSpan={6}>
                                        <div className="activity-empty-state">
                                            <span><Icon name="calendar" size={23}/></span>
                                            <h3>No activities yet</h3>
                                            <p>Add your first monitoring activity to start tracking campus progress.</p>
                                            <button type="button" onClick={startAdd} className="activity-add-button">Add your first activity</button>
                                        </div>
                                    </td></tr>
                                )}
                                {activities.length > 0 && filteredActivities.length === 0 && (
                                    <tr><td colSpan={6}><div className="activity-no-matches">No activities match these filters.</div></td></tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                    <footer className="activity-results-footer">Showing {filteredActivities.length} of {activities.length} activities</footer>
                </article><aside className="activity-insights"><article className="card activity-insight-card"><h2>Today’s schedule</h2><div className="activity-today-schedule"><span><small>{new Date().toLocaleDateString("en-US", { month: "short" })}</small><b>{new Date().getDate()}</b></span><div>{todayActivities.length ? todayActivities.map(activity => <p key={activity.id}><b>{activity.name}</b> · {activity.campus}</p>) : <p>No activities scheduled today</p>}</div></div></article><article className="card activity-insight-card"><h2>Participants by activity</h2>{activities.slice().sort((a, b) => b.participants - a.participants).map(activity => <div className="activity-participant-bar" key={activity.id}><div><span>{activity.name}</span><b>{activity.participants.toLocaleString()}</b></div><i><span style={{ width: `${totalParticipants ? Math.max(8, activity.participants / totalParticipants * 100) : 0}%` }}/></i></div>)}</article></aside></div>
            </div>

            {isAdding && <>
                <button type="button" className="activity-drawer-backdrop" aria-label="Close activity form" onClick={closeForm}/>
                <aside className="activity-drawer" role="dialog" aria-modal="true" aria-labelledby="activity-drawer-title">
                    <header className="activity-drawer-header">
                        <div><p>PROGRAM MONITORING</p><h2 id="activity-drawer-title">{editingActivity !== null ? "Edit activity" : "Add activity"}</h2><span>{editingActivity !== null ? "Update the details for this monitoring record." : "Enter the details for this monitoring record."}</span></div>
                        <button type="button" className="activity-drawer-close" aria-label="Close form" onClick={closeForm}><Icon name="close" size={19}/></button>
                    </header>
                    <form id="activity-form" onSubmit={submit} className="activity-drawer-form">
                        <div className="activity-form-fields">
                            <div className="activity-form-field activity-name-field">
                                <label htmlFor="activity-name">Activity name <span>Required</span></label>
                                <input id="activity-name" type="text" value={data.name} onChange={event => setData("name", event.target.value)} required placeholder="e.g. Orientation" aria-invalid={Boolean(errors.name)} aria-describedby={errors.name ? "activity-name-error" : undefined}/>
                                <FieldError id="activity-name-error" message={errors.name}/>
                            </div>
                            <div className="activity-form-field">
                                <label htmlFor="activity-campus">Campus <span>Required</span></label>
                                <select id="activity-campus" value={data.campus} onChange={event => setData("campus", event.target.value)} required aria-invalid={Boolean(errors.campus)} aria-describedby={errors.campus ? "activity-campus-error" : undefined}>
                                    <option>Main Campus</option><option>Tomas Oppus</option><option>Bontoc</option><option>San Juan</option><option>Hinunangan</option><option>Maasin City</option>
                                </select>
                                <FieldError id="activity-campus-error" message={errors.campus}/>
                            </div>
                            <div className="activity-form-field">
                                <label htmlFor="activity-date">Date <span>Required</span></label>
                                <input id="activity-date" type="date" value={data.activity_date} onChange={event => setData("activity_date", event.target.value)} required aria-invalid={Boolean(errors.activity_date)} aria-describedby={errors.activity_date ? "activity-date-error" : undefined}/>
                                <FieldError id="activity-date-error" message={errors.activity_date}/>
                            </div>
                            <div className="activity-form-field">
                                <label htmlFor="activity-women">Women <span>Required</span></label>
                                <input id="activity-women" type="number" min="0" step="1" required={!editingLegacyRecord} value={data.women_count} onChange={event => changeParticipants("women_count", event.target.value)} aria-invalid={Boolean(errors.women_count)} aria-describedby={errors.women_count ? "activity-women-error" : undefined}/>
                                <FieldError id="activity-women-error" message={errors.women_count}/>
                            </div>
                            <div className="activity-form-field">
                                <label htmlFor="activity-men">Men <span>Required</span></label>
                                <input id="activity-men" type="number" min="0" step="1" required={!editingLegacyRecord} value={data.men_count} onChange={event => changeParticipants("men_count", event.target.value)} aria-invalid={Boolean(errors.men_count)} aria-describedby={errors.men_count ? "activity-men-error" : undefined}/>
                                <FieldError id="activity-men-error" message={errors.men_count}/>
                            </div>
                            <div className="activity-form-field activity-total-field">
                                <label htmlFor="activity-total">Total participants <small>Calculated</small></label>
                                <input id="activity-total" type="text" readOnly value={`${totalCount.toLocaleString()}${legacySexNotRecorded ? " · sex not recorded" : ""}`} />
                            </div>
                            <div className="activity-form-field activity-form-status">
                                <label>Status <span>Required</span></label>
                                <div className="activity-status-options">{["Scheduled", "In review", "Completed"].map(value => <button key={value} type="button" className={data.status === value ? "selected" : ""} onClick={() => setData("status", value)}>{value}</button>)}</div>
                                <FieldError id="activity-status-error" message={errors.status}/>
                            </div>
                            <div className="activity-form-field activity-form-notes"><label htmlFor="activity-notes">Notes <small>(optional)</small></label><textarea id="activity-notes" value={notes} onChange={event => setNotes(event.target.value)} placeholder="Add objectives, venue or other details" rows={3}/></div>
                            <section className="activity-plastic-section" aria-labelledby="activity-plastic-title">
                                <div className="activity-plastic-heading"><div><h3 id="activity-plastic-title">Single-use plastic</h3><p>Choose the types this event will use. Counts start from the participant estimate and can be adjusted.</p></div><strong>{data.plastic_items.filter(item => item.included).reduce((sum, item) => sum + Number(item.item_count || 0), 0).toLocaleString()} items · {(data.plastic_items.filter(item => item.included).reduce((sum, item) => sum + plasticWeight(item.item_name, Number(item.item_count || 0)), 0) / 1000).toLocaleString(undefined, { maximumFractionDigits: 2 })} kg estimated</strong></div>
                                <div className="activity-plastic-list">{data.plastic_items.map((item, index) => {
                                    const grams = plasticWeight(item.item_name, Number(item.item_count || 0));
                                    return <div className={`activity-plastic-row ${item.included ? "is-included" : ""}`} key={item.item_name}>
                                        <label><input type="checkbox" checked={item.included} onChange={event => setData("plastic_items", data.plastic_items.map((current, rowIndex) => rowIndex === index ? { ...current, included: event.target.checked, item_count: event.target.checked ? (current.auto_calculated ? String(Number(plasticRates.find(rate => rate.item_name === current.item_name)?.items_per_participant || 0) * totalCount) : current.item_count) : "0", auto_calculated: event.target.checked } : current))}/><span>{item.item_name}</span></label>
                                        <input aria-label={`${item.item_name} estimated quantity`} type="number" min="0" step="1" disabled={!item.included} value={item.item_count} onChange={event => setData("plastic_items", data.plastic_items.map((current, rowIndex) => rowIndex === index ? { ...current, item_count: event.target.value, auto_calculated: false } : current))}/>
                                        <small>{item.included ? `${grams.toLocaleString(undefined, { maximumFractionDigits: 2 })} g · ${(grams / 1000).toLocaleString(undefined, { maximumFractionDigits: 3 })} kg estimated` : "Not included"}</small>
                                        {errors[`plastic_items.${index}.item_count`] && <small className="tracking-field-error">{errors[`plastic_items.${index}.item_count`]}</small>}
                                    </div>;
                                })}</div>
                            </section>
                            <div className="activity-form-preview"><span>?</span><div><small>Preview in table</small><b>{data.name || "Activity name"}</b><p>{data.campus || "No campus"} · {formatDate(data.activity_date)} · {legacySexNotRecorded ? `${totalCount.toLocaleString()} participants (sex not recorded)` : womenCount === null || menCount === null ? "Enter both participant counts" : `${totalCount.toLocaleString()} participants (${womenCount.toLocaleString()} women, ${menCount.toLocaleString()} men)`} · {data.plastic_items.filter(item => item.included).reduce((sum, item) => sum + Number(item.item_count || 0), 0).toLocaleString()} plastic items estimated</p></div><StatusBadge value={data.status}/></div>
                        </div>
                        <footer className="activity-drawer-actions">
                            <button type="button" className="activity-cancel-button" onClick={closeForm}>Cancel</button>
                            <button type="submit" className="activity-save-button" disabled={processing}>{processing ? "Saving…" : editingActivity !== null ? "Save changes" : "Save activity"}</button>
                        </footer>
                    </form>
                </aside>
            </>}
        </AuthenticatedLayout>
    );
}
