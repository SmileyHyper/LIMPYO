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

export default function PolicyCompliance({ auth, assessments = [] }) {
    const [isAdding, setIsAdding] = useState(false);

    const { data, setData, post, processing, reset, errors } = useForm({
        campus: 'Main Campus',
        compliance_rate: "95",
        status_note: 'Assessment is up to date',
    });

    const rates = assessments.map((assessment) => Number(assessment.compliance_rate) || 0);
    const overallCompliance = rates.length > 0
        ? Math.round(rates.reduce((sum, rate) => sum + rate, 0) / rates.length)
        : 96;
    const highestAssessment = assessments.reduce((highest, assessment) => !highest || Number(assessment.compliance_rate) > Number(highest.compliance_rate) ? assessment : highest, null);
    const lowestAssessment = assessments.reduce((lowest, assessment) => !lowest || Number(assessment.compliance_rate) < Number(lowest.compliance_rate) ? assessment : lowest, null);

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
            <div className="reference-module-page compliance-reference-page">
                <div className="ref-breadcrumb"><div>Monitoring <span>/</span> <b>Policy Compliance</b></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>
                <header className="ref-page-header"><div><h1>Policy Compliance</h1><p>See how each campus is following the single-use plastics policy.</p></div><div className="compliance-page-actions"><button type="button" className="ref-export" onClick={() => { const csv = [["Campus", "Compliance rate", "Status"], ...assessments.map(a => [a.campus, `${a.compliance_rate}%`, a.status_note])].map(row => row.map(value => `"${String(value).replaceAll('"', '""')}"`).join(",")).join("\n"); const url = URL.createObjectURL(new Blob([csv], { type: "text/csv" })); const link = document.createElement("a"); link.href = url; link.download = "policy-compliance.csv"; link.click(); URL.revokeObjectURL(url); }}><Icon name="check" size={16}/> Export</button><button onClick={() => setIsAdding(!isAdding)} className="activity-add-button">{isAdding ? "Cancel" : "+ New assessment"}</button></div></header>

                <div className="ref-summary-grid compliance-summary-grid">
                    <article className="ref-summary-primary"><span>Overall compliance rate</span><strong>{overallCompliance}%</strong><small>University-wide</small></article>
                    <article><span>Highest</span><strong className="compliance-green-value">{highestAssessment ? highestAssessment.compliance_rate : "—"}{highestAssessment ? "%" : ""}</strong><small>{highestAssessment?.campus || "No assessments yet"}</small></article>
                    <article><span>Lowest</span><strong className="compliance-amber-value">{lowestAssessment ? lowestAssessment.compliance_rate : "—"}{lowestAssessment ? "%" : ""}</strong><small>{lowestAssessment?.campus || "No assessments yet"}</small></article>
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
                                    onChange={e => setData('compliance_rate', e.target.value)}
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
                            <h3 className="text-navy font-bold">Latest campus assessments</h3>
                            <span className="text-gray-500 text-xs">One current assessment per campus</span>
                        </div>
                        <span className="compliance-count">{assessments.length} {assessments.length === 1 ? "campus" : "campuses"} monitored</span>
                    </div>
                    {assessments.length ? <div className="compliance-grid grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 p-4">
                        {assessments.map((assessment) => (
                            <article
                                key={assessment.id}
                                className="compliance-campus-card"
                            >
                                <div className="campus-score flex justify-between items-center mb-3">
                                    <span className="flex items-center gap-2 text-navy font-bold text-sm">
                                        <Icon name="shield" size={18}/> {assessment.campus}
                                    </span>
                                    <b className={Number(assessment.compliance_rate) < 95 ? "compliance-rate-low" : ""}>{assessment.compliance_rate}%</b>
                                </div>
                                <div className="progress h-2 bg-green-100 rounded-full overflow-hidden">
                                    <i style={{width: `${Math.max(0, Math.min(100, Number(assessment.compliance_rate) || 0))}%`}} className="block h-full bg-gradient-to-r from-green-600 to-green-400 rounded-full"></i>
                                </div>
                                <small className="block text-gray-500 text-xs mt-2">{assessment.status_note}</small>
                            </article>
                        ))}
                    </div> : <div className="compliance-empty-state"><Icon name="shield" size={24}/><strong>No assessments yet</strong><span>Add an assessment to start tracking campus compliance.</span><button type="button" onClick={() => setIsAdding(true)}>Add first assessment</button></div>}
                </article>
            </div>
        </AuthenticatedLayout>
    );
}
