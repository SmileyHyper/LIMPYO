import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head, useForm } from "@inertiajs/react";
import { useState, ReactNode } from "react";

type IconName =
  | "activity" | "bars" | "calendar" | "check" | "chevron" | "download"
  | "eye" | "eyeOff" | "leaf" | "lock" | "logout" | "mail"
  | "menu" | "people" | "recycle" | "settings" | "shield" | "user";

const paths: Record<IconName, ReactNode> = {
  activity: <><path d="M4 19V5m0 14h16"/><path d="m7 15 3-4 3 2 5-7"/></>,
  bars: <><path d="M4 20V10m6 10V4m6 16v-7m4 7H2"/></>,
  calendar: <><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></>,
  check: <path d="m5 12 4 4L19 6"/>,
  chevron: <path d="m9 18 6-6-6-6"/>,
  download: <><path d="M12 3v12m0 0 4-4m-4 4-4-4"/><path d="M5 20h14"/></>,
  eye: <><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"/><circle cx="12" cy="12" r="2.5"/></>,
  eyeOff: <><path d="m3 3 18 18M10.5 6.2A11 11 0 0 1 12 6c6.5 0 10 6 10 6a16 16 0 0 1-2.1 2.8M6.3 6.3C3.5 8.1 2 12 2 12s3.5 6 10 6c1.5 0 2.8-.3 4-.8"/></>,
  leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
  lock: <><rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3"/></>,
  logout: <><path d="M10 17l5-5-5-5m5 5H3"/><path d="M14 4h5a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2h-5"/></>,
  mail: <><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></>,
  menu: <path d="M4 7h16M4 12h16M4 17h16"/>,
  people: <><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.9M16 3.1a4 4 0 0 1 0 7.8"/></>,
  recycle: <><path d="m7 19-3-5 3-5m-3 5h7"/><path d="m9 5 3-2 4 3-2 3"/><path d="m18 9 3 5-3 5h-5"/></>,
  settings: <><circle cx="12" cy="12" r="3"/><path d="M19 13.5v-3l-2-.7-.6-1.4.9-1.9-2.1-2.1-1.9.9-1.4-.6L11.2 3h-3l-.7 2-1.4.6-1.9-.9-2.1 2.1.9 1.9-.6 1.4-2 .7v3l2 .7.6 1.4-.9 1.9 2.1 2.1 1.9-.9 1.4.6.7 2h3l.7-2 1.4-.6 1.9.9 2.1-2.1-.9-1.9.6-1.4 2-.7Z"/></>,
  shield: <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/>,
  user: <><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></>,
};

function Icon({ name, size = 20, className = "" }: { name: IconName; size?: number; className?: string }) {
  return <svg aria-hidden="true" className={className} width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
  return <article className="card kpi"><div className={`kpi-icon ${tone}`}><Icon name={icon} size={25}/></div><div><span>{label}</span><strong>{value}</strong></div></article>;
}

function StatusBadge({ value }: { value: string }) {
  return <span className={`status-badge ${value.toLowerCase().replace(" ", "-")}`}>{value}</span>;
}

export default function ActivityMonitoring({ auth, activities }) {
    const [search, setSearch] = useState("");
    const [statusFilter, setStatusFilter] = useState("All statuses");
    const [isAdding, setIsAdding] = useState(false);

    const { data, setData, post, processing, reset, errors } = useForm({
        name: '',
        campus: 'Main Campus',
        activity_date: new Date().toISOString().split('T')[0],
        participants: 0,
        status: 'Completed',
    });

    const filteredActivities = activities.filter((activity) => {
        const matchesSearch = activity.name.toLowerCase().includes(search.toLowerCase()) ||
                             activity.campus.toLowerCase().includes(search.toLowerCase());
        const matchesStatus = statusFilter === "All statuses" || activity.status === statusFilter;
        return matchesSearch && matchesStatus;
    });

    const submit = (e: React.FormEvent) => {
        e.preventDefault();
        post(route('activities.store'), {
            onSuccess: () => {
                setIsAdding(false);
                reset();
            },
        });
    };

    return (
        <AuthenticatedLayout
            user={auth.user}
            selected="Activity Monitoring"
        >
            <Head title="Activity Monitoring" />

            <div className="py-12">
                <div className="mx-auto max-w-7xl sm:px-6 lg:px-8">
                    <div className="module-heading flex justify-between items-center mb-6">
                        <div className="page-title flex items-center gap-4">
                            <span className="p-3 bg-navy text-white rounded-lg"><Icon name="calendar" /></span>
                            <div>
                                <small className="text-gold-dark font-bold uppercase tracking-widest text-xs">PROGRAM MONITORING</small>
                                <h2 className="text-2xl font-bold text-navy">Activity Monitoring</h2>
                            </div>
                        </div>
                        <button
                            onClick={() => setIsAdding(!isAdding)}
                            className="module-action px-4 py-2 bg-navy text-white rounded-lg font-bold text-sm"
                        >
                            {isAdding ? "Cancel" : "+ Add activity"}
                        </button>
                    </div>

                    <div className="module-stats grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
                        <Kpi icon="calendar" label="Total Activities" value={activities.length.toString()} tone="green"/>
                        <Kpi icon="check" label="Completed" value={activities.filter(a => a.status === 'Completed').length.toString()} tone="blue"/>
                        <Kpi icon="activity" label="In Review" value={activities.filter(a => a.status === 'In review').length.toString()} tone="purple"/>
                        <Kpi icon="calendar" label="Scheduled" value={activities.filter(a => a.status === 'Scheduled').length.toString()} tone="lavender"/>
                    </div>

                    {isAdding && (
                        <article className="card module-card p-6 mb-6 bg-white rounded-xl shadow-sm border border-gray-100">
                            <h3 className="text-lg font-bold text-navy mb-4">Add New Monitoring Activity</h3>
                            <form onSubmit={submit} className="grid grid-cols-1 md:grid-cols-2 gap-4">
                                <div>
                                    <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Activity Name</label>
                                    <input
                                        type="text"
                                        value={data.name}
                                        onChange={e => setData('name', e.target.value)}
                                        className="w-full border-gray-300 rounded-lg text-sm"
                                        placeholder="e.g. Plastic-Free Orientation Week"
                                    />
                                    {errors.name && <p className="text-red-500 text-xs mt-1">{errors.name}</p>}
                                </div>
                                <div>
                                    <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Campus</label>
                                    <select
                                        value={data.campus}
                                        onChange={e => setData('campus', e.target.value)}
                                        className="w-full border-gray-300 rounded-lg text-sm"
                                    >
                                        <option>Main Campus</option>
                                        <option>Tomas Oppus</option>
                                        <option>Bontoc</option>
                                        <option>San Juan</option>
                                        <option>Hinunangan</option>
                                        <option>Maasin City</option>
                                    </select>
                                </div>
                                <div>
                                    <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Date</label>
                                    <input
                                        type="date"
                                        value={data.activity_date}
                                        onChange={e => setData('activity_date', e.target.value)}
                                        className="w-full border-gray-300 rounded-lg text-sm"
                                    />
                                </div>
                                <div>
                                    <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Participants</label>
                                    <input
                                        type="number"
                                        value={data.participants}
                                        onChange={e => setData('participants', parseInt(e.target.value))}
                                        className="w-full border-gray-300 rounded-lg text-sm"
                                    />
                                </div>
                                <div>
                                    <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Status</label>
                                    <select
                                        value={data.status}
                                        onChange={e => setData('status', e.target.value)}
                                        className="w-full border-gray-300 rounded-lg text-sm"
                                    >
                                        <option>Completed</option>
                                        <option>In review</option>
                                        <option>Scheduled</option>
                                    </select>
                                </div>
                                <div className="md:col-span-2 flex justify-end">
                                    <button
                                        type="submit"
                                        disabled={processing}
                                        className="px-6 py-2 bg-navy text-white rounded-lg font-bold text-sm"
                                    >
                                        {processing ? "Saving..." : "Save Activity"}
                                    </button>
                                </div>
                            </form>
                        </article>
                    )}

                    <article className="card module-card bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
                        <div className="table-tools flex flex-col md:flex-row justify-between items-center p-4 border-b border-gray-100 gap-4">
                            <div>
                                <h3 className="text-navy font-bold">Recent monitoring activities</h3>
                                <span className="text-gray-500 text-xs">University-wide monitoring records</span>
                            </div>
                            <div className="table-filters flex gap-2">
                                <input
                                    value={search}
                                    onChange={(e) => setSearch(e.target.value)}
                                    placeholder="Search activities or campus"
                                    className="border-gray-300 rounded-lg text-sm h-9"
                                />
                                <select
                                    value={statusFilter}
                                    onChange={(e) => setStatusFilter(e.target.value)}
                                    className="border-gray-300 rounded-lg text-sm h-9"
                                >
                                    <option>All statuses</option>
                                    <option>Completed</option>
                                    <option>In review</option>
                                    <option>Scheduled</option>
                                </select>
                            </div>
                        </div>
                        <div className="data-table-wrap overflow-x-auto">
                            <table className="w-full text-left text-sm">
                                <thead className="bg-gray-50 text-gray-500 uppercase text-[10px] tracking-wider font-bold">
                                    <tr>
                                        <th className="px-4 py-3">Activity</th>
                                        <th className="px-4 py-3">Campus</th>
                                        <th className="px-4 py-3">Date</th>
                                        <th className="px-4 py-3">Participants</th>
                                        <th className="px-4 py-3">Status</th>
                                        <th className="px-4 py-3 text-right">Action</th>
                                    </tr>
                                </thead>
                                <tbody className="divide-y divide-gray-100">
                                    {filteredActivities.map((activity) => (
                                        <tr key={activity.id} className="hover:bg-gray-50 transition-colors">
                                            <td className="px-4 py-4 font-bold text-navy">{activity.name}</td>
                                            <td className="px-4 py-4 text-gray-600">{activity.campus}</td>
                                            <td className="px-4 py-4 text-gray-600">{activity.activity_date}</td>
                                            <td className="px-4 py-4 text-gray-600">{activity.participants.toLocaleString()}</td>
                                            <td className="px-4 py-4">
                                                <StatusBadge value={activity.status}/>
                                            </td>
                                            <td className="px-4 py-4 text-right">
                                                <button className="text-blue-600 font-bold hover:underline">View</button>
                                            </td>
                                        </tr>
                                    ))}
                                    {filteredActivities.length === 0 && (
                                        <tr>
                                            <td colSpan={6} className="px-4 py-12 text-center text-gray-500">
                                                No activities match these filters.
                                            </td>
                                        </tr>
                                    )}
                                </tbody>
                            </table>
                        </div>
                    </article>
                </div>
            </div>
        </AuthenticatedLayout>
    );
}
