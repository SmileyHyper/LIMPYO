import { Chart as ChartJS, ArcElement, Tooltip, Legend } from 'chart.js';
import { Doughnut } from 'react-chartjs-2';
import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head } from "@inertiajs/react";
import { ReactNode } from "react";

ChartJS.register(ArcElement, Tooltip, Legend);

type IconName = "people" | "leaf";

const paths: Record<IconName, ReactNode> = {
  people: <><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.9M16 3.1a4 4 0 0 1 0 7.8"/></>,
  leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
};

function Icon({ name, size = 20 }: { name: IconName; size?: number }) {
  return <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
    return <article className="card p-4 flex items-center gap-3"><div className={`p-3 rounded-lg ${tone === 'purple' ? 'bg-purple-100 text-purple-700' : 'bg-blue-100 text-blue-700'}`}><Icon name={icon} size={25}/></div><div><span className="text-xs text-gray-500">{label}</span><strong className="block text-xl font-bold">{value}</strong></div></article>;
}

export default function GadAnalytics({ auth, stats }) {
    const data = {
        labels: ['Women', 'Men'],
        datasets: [{
            data: [stats.womenCount.replace(/,/g, ''), stats.menCount.replace(/,/g, '')],
            backgroundColor: ['#7046ad', '#1964b4'],
            hoverBackgroundColor: ['#5a378a', '#144e8f'],
            borderWidth: 0,
        }],
    };

    return (
        <AuthenticatedLayout user={auth.user} selected="GAD Analytics">
            <Head title="GAD Analytics" />
            <div className="py-12 px-6">
                <h2 className="text-2xl font-bold text-navy mb-6">GAD Analytics Dashboard</h2>

                <div className="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
                    <Kpi icon="people" label="Women Participants" value={stats.womenCount} tone="purple" />
                    <Kpi icon="people" label="Men Participants" value={stats.menCount} tone="blue" />
                    <Kpi icon="people" label="Total" value={stats.total} tone="blue" />
                    <Kpi icon="leaf" label="Women-led Activities" value="92" tone="green" />
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <article className="card p-6 bg-white shadow-sm border border-gray-100 rounded-xl">
                        <h3 className="font-bold text-navy mb-4">Participation Distribution</h3>
                        <div className="h-64 flex items-center justify-center">
                            <Doughnut data={data} options={{ maintainAspectRatio: false }} />
                        </div>
                    </article>
                    <article className="card p-6 bg-white shadow-sm border border-gray-100 rounded-xl">
                        <h3 className="font-bold text-navy mb-4">Contribution by Sex</h3>
                        <div className="space-y-4">
                            <div className="p-4 bg-purple-50 border border-purple-100 rounded-lg">
                                <h4 className="font-bold text-purple-800">Women</h4>
                                <p className="text-sm text-purple-600">60% of total participation</p>
                            </div>
                            <div className="p-4 bg-blue-50 border border-blue-100 rounded-lg">
                                <h4 className="font-bold text-blue-800">Men</h4>
                                <p className="text-sm text-blue-600">40% of total participation</p>
                            </div>
                        </div>
                    </article>
                </div>
            </div>
        </AuthenticatedLayout>
    );
}
