import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head, useForm } from "@inertiajs/react";
import { ReactNode, useState } from "react";

type IconName = "shield" | "check";

const paths: Record<IconName, ReactNode> = {
  shield: <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/>,
  check: <path d="m5 12 4 4L19 6"/>,
};

function Icon({ name, size = 20 }: { name: IconName; size?: number }) {
  return <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
    return <article className="card p-4 flex items-center gap-3"><div className={`p-3 rounded-lg ${tone === 'green' ? 'bg-green-100 text-green-700' : 'bg-blue-100 text-blue-700'}`}><Icon name={icon} size={25}/></div><div><span className="text-xs text-gray-500">{label}</span><strong className="block text-xl font-bold">{value}</strong></div></article>;
}

export default function PolicyCompliance({ auth, assessments }) {
    const [isAdding, setIsAdding] = useState(false);

    const { data, setData, post, processing, reset, errors } = useForm({
        campus: 'Main Campus',
        compliance_rate: 95,
        status_note: 'Assessment is up to date',
    });

    const overallCompliance = assessments.length > 0
        ? Math.round(assessments.reduce((sum, a) => sum + a.compliance_rate, 0) / assessments.length)
        : 96;

    const submit = (e: React.FormEvent) => {
        e.preventDefault();
        post(route('compliance.store'), {
            onSuccess: () => {
                setIsAdding(false);
                reset();
            },
        });
    };

    return (
        <AuthenticatedLayout user={auth.user} selected="Policy Compliance">
            <Head title="Policy Compliance" />
            <div className="py-12 px-6">
                <div className="module-heading flex justify-between items-center mb-6">
                    <div className="page-title flex items-center gap-4">
                        <span className="p-3 bg-navy text-white rounded-lg"><Icon name="shield" /></span>
                        <div>
                            <small className="text-gold-dark font-bold uppercase tracking-widest text-xs">POLICY OVERSIGHT</small>
                            <h2 className="text-2xl font-bold text-navy">Policy Compliance</h2>
                        </div>
                    </div>
                    <button
                        onClick={() => setIsAdding(!isAdding)}
                        className="module-action px-4 py-2 bg-navy text-white rounded-lg font-bold text-sm"
                    >
                        {isAdding ? "Cancel" : "+ New assessment"}
                    </button>
                </div>

                <div className="module-stats grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
                    <Kpi icon="shield" label="Overall Compliance" value={`${overallCompliance}%`} tone="green"/>
                    <Kpi icon="check" label="Checks Completed" value={assessments.length.toString()} tone="blue"/>
                    <Kpi icon="shield" label="Open Findings" value="6" tone="purple"/>
                    <Kpi icon="check" label="Due This Week" value="3" tone="lavender"/>
                </div>

                {isAdding && (
                    <article className="card module-card p-6 mb-6 bg-white rounded-xl shadow-sm border border-gray-100">
                        <h3 className="text-lg font-bold text-navy mb-4">New Assessment</h3>
                        <form onSubmit={submit} className="grid grid-cols-1 md:grid-cols-3 gap-4">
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
                                <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Compliance Rate (%)</label>
                                <input
                                    type="number"
                                    value={data.compliance_rate}
                                    onChange={e => setData('compliance_rate', parseInt(e.target.value))}
                                    min="0" max="100"
                                    className="w-full border-gray-300 rounded-lg text-sm"
                                />
                                {errors.compliance_rate && <p className="text-red-500 text-xs mt-1">{errors.compliance_rate}</p>}
                            </div>
                            <div>
                                <label className="block text-xs font-bold text-gray-700 mb-1 uppercase">Status Note</label>
                                <input
                                    type="text"
                                    value={data.status_note}
                                    onChange={e => setData('status_note', e.target.value)}
                                    className="w-full border-gray-300 rounded-lg text-sm"
                                    placeholder="e.g. Assessment is up to date"
                                />
                                {errors.status_note && <p className="text-red-500 text-xs mt-1">{errors.status_note}</p>}
                            </div>
                            <div className="md:col-span-3 flex justify-end">
                                <button
                                    type="submit"
                                    disabled={processing}
                                    className="px-6 py-2 bg-navy text-white rounded-lg font-bold text-sm"
                                >
                                    {processing ? "Saving..." : "Save Assessment"}
                                </button>
                            </div>
                        </form>
                    </article>
                )}

                <article className="card module-card bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
                    <div className="table-tools flex flex-col md:flex-row justify-between items-center p-4 border-b border-gray-100 gap-4">
                        <div>
                            <h3 className="text-navy font-bold">Campus policy checks</h3>
                            <span className="text-gray-500 text-xs">Latest assessment status</span>
                        </div>
                        <button className="outline-button px-4 py-2 border border-navy text-navy rounded-lg font-bold text-sm hover:bg-navy hover:text-white">
                            <Icon name="check" size={16} className="inline mr-1"/> Send reminders
                        </button>
                    </div>
                    <div className="compliance-grid grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 p-4">
                        {assessments.map((assessment) => (
                            <button
                                key={assessment.id}
                                className="min-h-[102px] border border-gray-200 rounded-lg p-4 text-left bg-white hover:border-green-400 hover:shadow-md transition-all"
                            >
                                <div className="campus-score flex justify-between items-center mb-3">
                                    <span className="flex items-center gap-2 text-navy font-bold text-sm">
                                        <Icon name="shield" size={18}/> {assessment.campus}
                                    </span>
                                    <b className="text-green-700 text-xl">{assessment.compliance_rate}%</b>
                                </div>
                                <div className="progress h-2 bg-green-100 rounded-full overflow-hidden">
                                    <i style={{width: `${assessment.compliance_rate}%`}} className="block h-full bg-gradient-to-r from-green-600 to-green-400 rounded-full"></i>
                                </div>
                                <small className="block text-gray-500 text-xs mt-2">{assessment.status_note}</small>
                            </button>
                        ))}
                    </div>
                </article>
            </div>
        </AuthenticatedLayout>
    );
}
