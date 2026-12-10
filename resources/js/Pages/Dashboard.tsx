import { FormEvent, ReactNode, useEffect, useState } from "react";
import campusImage from "../assets/slsu-campus.png";
import AuthenticatedLayout from "@/Layouts/AuthenticatedLayout";
import { Head } from "@inertiajs/react";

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

function Logo({ compact = false }: { compact?: boolean }) {
  return <div className={`logo ${compact ? "logo-compact" : ""}`} aria-label="LIMPYO SLSU">
    <div className="logo-mark"><Icon name="leaf" size={compact ? 19 : 26} /><span>SLSU</span></div>
    {!compact && <div><b>LIMPYO</b><small>SOUTHERN LEYTE STATE UNIVERSITY</small></div>}
  </div>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
  return <article className="card kpi"><div className={`kpi-icon ${tone}`}><Icon name={icon} size={25}/></div><div><span>{label}</span><strong>{value}</strong></div></article>;
}

function Skeleton({ className = "" }: { className?: string }) {
  return <div className={`skeleton ${className}`} />;
}

function SexCard({ sex, count, share, estimatedKg }: { sex: "Women" | "Men"; count: string; share: string; estimatedKg: number }) {
  const women = sex === "Women";
  return <div className={`sex-card ${women ? "women" : "men"}`}>
    <div className="sex-head"><span><Icon name="people" size={22}/>{sex}</span><b>{share}</b></div>
    <strong>{count}</strong><small>Participants</small><span className="sex-weight-estimate">{estimatedKg.toLocaleString(undefined, { minimumFractionDigits: 1, maximumFractionDigits: 1 })} kg est.</span>
  </div>;
}

const campuses = [["Main Campus", 98], ["Tomas Oppus", 96], ["Bontoc", 95], ["San Juan", 94], ["Hinunangan", 97], ["Maasin City", 96]] as const;

function Donut({ women, men, total }: { women: number; men: number; total: number }) {
  const womenPercent = total ? Math.round(women / total * 100) : 0;
  return <div className="donut-wrap">
    <div className="donut" style={{ background: total ? `conic-gradient(#7046ad 0 ${womenPercent}%, #2877bd ${womenPercent}% 100%)` : "#e5eaf0" }} title={`Women: ${women.toLocaleString()} (${womenPercent}%) | Men: ${men.toLocaleString()} (${total ? 100 - womenPercent : 0}%)`}><div><strong>{total.toLocaleString()}</strong><span>Recorded participants</span></div></div>
    <div className="legend"><span><i className="purple"/> <b>Women</b> {womenPercent}% ({women.toLocaleString()})</span><span><i className="blue"/> <b>Men</b> {total ? 100 - womenPercent : 0}% ({men.toLocaleString()})</span></div>
  </div>;
}

function CardTitle({ title, subtitle }: { title: string; subtitle?: string }) {
  return <div className="card-title"><div><h3>{title}</h3>{subtitle && <span>{subtitle}</span>}</div><button aria-label={`More options for ${title}`}>•••</button></div>;
}

function Impact({ icon, label, value }: { icon: IconName; label: string; value: string }) {
  return <div className="impact-metric"><span><Icon name={icon}/></span><div><small>{label}</small><b>{value}</b></div></div>;
}

function DashboardContent({ activities, measurements }: { activities: any[]; measurements: any[] }) {
  const womenParticipants = activities.reduce((total, activity) => total + (activity.women_count === null ? 0 : Number(activity.women_count)), 0);
  const menParticipants = activities.reduce((total, activity) => total + (activity.men_count === null ? 0 : Number(activity.men_count)), 0);
  const sexRecordedParticipants = womenParticipants + menParticipants;
  const totalParticipants = activities.reduce((total, activity) => total + Number(activity.participants ?? 0), 0);
  const sexNotRecorded = activities.filter((activity) => activity.women_count === null || activity.men_count === null).reduce((total, activity) => total + Number(activity.participants ?? 0), 0);
  const weightByActivity = measurements.reduce((totals: Record<number, number>, row) => {
    const activityId = Number(row.activity_id);
    totals[activityId] = (totals[activityId] || 0) + Number(row.weight_grams || 0);
    return totals;
  }, {});
  const allocatedPlasticGrams = activities.reduce((totals, activity) => {
    if (activity.status !== "Completed" || activity.women_count === null || activity.men_count === null) return totals;
    const women = Number(activity.women_count);
    const men = Number(activity.men_count);
    const participants = women + men;
    if (!participants) return totals;
    const weight = weightByActivity[Number(activity.id)] || 0;
    totals.women += weight * women / participants;
    totals.men += weight * men / participants;
    return totals;
  }, { women: 0, men: 0 });
  const womenShare = sexRecordedParticipants ? Math.round(womenParticipants / sexRecordedParticipants * 100) : 0;
  const menShare = sexRecordedParticipants ? 100 - womenShare : 0;
  const itemTotals = measurements.reduce((totals: Record<string, number>, row) => {
    totals[row.item_name] = (totals[row.item_name] || 0) + Number(row.item_count || 0);
    return totals;
  }, {});
  const itemRows = Object.entries(itemTotals).sort((a, b) => b[1] - a[1]).map(([name, count]) => [name, count.toLocaleString()]);
  const totalItems = measurements.reduce((total, row) => total + Number(row.item_count || 0), 0);
  const wasteGrams = measurements.reduce((total, row) => total + Number(row.weight_grams || 0), 0);
  const wasteKg = `${(wasteGrams / 1000).toLocaleString(undefined, { maximumFractionDigits: 2 })} kg`;
  const bars = Object.entries(itemTotals).sort((a, b) => b[1] - a[1]).map(([name, value]) => [name, value, value >= 1000 ? `${Math.round(value / 1000)}k` : String(value)]);
  const maxBar = Math.max(1, ...bars.map(([, value]) => Number(value)));
  return <div className="dashboard-content">
    <section className="kpi-grid" aria-label="Key metrics">
      <Kpi icon="calendar" label="Activities Monitored" value={activities.length.toLocaleString()} tone="green"/>
      <Kpi icon="people" label="Total Participants" value={totalParticipants.toLocaleString()} tone="blue"/>
      <Kpi icon="people" label="Women Participants" value={`${womenParticipants.toLocaleString()} (${womenShare}%)`} tone="purple"/>
      <Kpi icon="people" label="Men Participants" value={`${menParticipants.toLocaleString()} (${menShare}%)`} tone="sky"/>
      <Kpi icon="leaf" label="Single-Use Items Avoided" value={totalItems.toLocaleString()} tone="green"/>
      <Kpi icon="recycle" label="Estimated Waste Prevented" value={wasteKg} tone="lavender"/>
    </section>
    <section className="row-feature">
      <article className="card gad-card">
        <div className="gold-header"><h3>Participation by sex</h3></div>
        <div className="sex-grid"><SexCard sex="Women" count={womenParticipants.toLocaleString()} share={`${womenShare}%`} estimatedKg={allocatedPlasticGrams.women / 1000}/><SexCard sex="Men" count={menParticipants.toLocaleString()} share={`${menShare}%`} estimatedKg={allocatedPlasticGrams.men / 1000}/></div>
        <p className="sex-estimate-note">Estimated share, allocated by participant count.</p>
        <p className="footnote">{sexRecordedParticipants.toLocaleString()} participants have recorded counts by sex; {sexNotRecorded.toLocaleString()}</p>
      </article> participants have sex not recorded.
      <article className="card chart-card"><CardTitle title="Participants Distribution by Sex" subtitle="Recorded women and men counts"/><Donut women={womenParticipants} men={menParticipants} total={sexRecordedParticipants}/></article>
      <article className="card compliance"><CardTitle title="Overall Compliance Rate"/><div className="shield-icon"><Icon name="shield" size={42}/><Icon name="check" size={20}/></div><strong>96%</strong><span>UNIVERSITY-WIDE</span><div className="progress"><i style={{width: "96%"}}/></div><Icon name="leaf" size={115} className="watermark"/></article>
    </section>
    <section className="row-three bottom-row">
      <article className="card item-list"><CardTitle title="Single-Use Food Service Items Monitored" subtitle="Items Avoided"/>
        <div>{itemRows.map(([label, count], i) => <div className="list-row" key={label}><span className="mini-icon">{i % 2 ? "◇" : "○"}</span><span>{label}</span><b>{count}</b></div>)}</div>
        <div className="total-row"><span>TOTAL SINGLE-USE ITEMS ESTIMATED</span><b>{totalItems.toLocaleString()}</b></div>
      </article>
      <article className="card bar-card"><CardTitle title="Single-Use Items Avoided by Category"/>
        <div className="bar-chart">{bars.map(([label, value, display], i) => <div className="bar-column" key={label} title={`${label}: ${Number(value).toLocaleString()} estimated items`}><b>{display}</b><div className={`bar b${i % 7}`} style={{height: `${Math.max(8, Number(value) / maxBar * 125)}px`}}/><span>{String(label)}</span></div>)}</div>
        <p className="chart-note">Estimated item counts from completed activities</p>
      </article>
      <article className="card campus-card"><CardTitle title="Compliance Performance by Campus" subtitle="Policy compliance rate"/>
        <div className="campus-list">{campuses.map(([name, value]) => <div className="campus-progress" key={name}><div><span>{name}</span><b>{value}%</b></div><div className="progress"><i style={{width: `${value}%`}}/></div></div>)}</div>
        <div className="campus-average"><Icon name="check" size={18}/><span>University average</span><b>96%</b></div>
      </article>
    </section>
    <section className="impact-strip">
      <div className="impact-title"><span><Icon name="leaf" size={27}/></span><div><small>ENVIRONMENTAL IMPACT</small><b>Collective progress</b></div></div>
      <Impact icon="recycle" label="Estimated Plastic Weight" value={wasteKg}/>
      <Impact icon="leaf" label="Estimated Plastic Items" value={totalItems.toLocaleString()}/>
      <Impact icon="activity" label="Reduction from Baseline" value="↓ 35%"/>
    </section>
  </div>;
}

export default function Dashboard({ auth, activities = [], measurements = [] }: { auth: any; activities?: any[]; measurements?: any[] }) {
    return (
        <AuthenticatedLayout
            user={auth.user}
        >
            <Head title="Dashboard" />
            <div className="dashboard-page py-12">
              <div className="mx-auto max-w-7xl sm:px-6 lg:px-8">
                <DashboardContent activities={activities} measurements={measurements} />
              </div>
            </div>
        </AuthenticatedLayout>
    );
}
