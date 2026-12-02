import { FormEvent, ReactNode, useEffect, useState } from "react";
import campusImage from "./assets/slsu-campus.png";

type IconName =
  | "activity" | "bars" | "calendar" | "check" | "chevron" | "download"
  | "eye" | "eyeOff" | "female" | "leaf" | "lock" | "logout" | "mail"
  | "male" | "menu" | "people" | "recycle" | "settings" | "shield" | "user";

const paths: Record<IconName, ReactNode> = {
  activity: <><path d="M4 19V5m0 14h16"/><path d="m7 15 3-4 3 2 5-7"/></>,
  bars: <><path d="M4 20V10m6 10V4m6 16v-7m4 7H2"/></>,
  calendar: <><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></>,
  check: <path d="m5 12 4 4L19 6"/>,
  chevron: <path d="m9 18 6-6-6-6"/>,
  download: <><path d="M12 3v12m0 0 4-4m-4 4-4-4"/><path d="M5 20h14"/></>,
  eye: <><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"/><circle cx="12" cy="12" r="2.5"/></>,
  eyeOff: <><path d="m3 3 18 18M10.5 6.2A11 11 0 0 1 12 6c6.5 0 10 6 10 6a16 16 0 0 1-2.1 2.8M6.3 6.3C3.5 8.1 2 12 2 12s3.5 6 10 6c1.5 0 2.8-.3 4-.8"/></>,
  female: <><circle cx="12" cy="8" r="5"/><path d="M12 13v8m-3-3h6"/></>,
  leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
  lock: <><rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3"/></>,
  logout: <><path d="M10 17l5-5-5-5m5 5H3"/><path d="M14 4h5a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2h-5"/></>,
  mail: <><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></>,
  male: <><circle cx="10" cy="14" r="5"/><path d="m14 10 6-6m-5 0h5v5"/></>,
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

function RibbonBadge({ compact = false }: { compact?: boolean }) {
  return <div className={`ribbon ${compact ? "ribbon-compact" : ""}`}>
    <span>with <b>GAD Integration</b></span>
    <Icon name="female" className="female" size={18} /><Icon name="male" className="male" size={18} />
  </div>;
}

function Login({ onSuccess }: { onSuccess: () => void }) {
  const [showPassword, setShowPassword] = useState(false);
  const [status, setStatus] = useState<"default" | "loading" | "error">("default");
  const submit = (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    setStatus("loading");
    window.setTimeout(() => {
      if (!String(form.get("email")).includes("@") || String(form.get("password")).length < 4) setStatus("error");
      else onSuccess();
    }, 900);
  };
  return <main className="login-screen" style={{ "--campus": `url(${campusImage})` } as React.CSSProperties}>
    <div className="login-photo" />
    <div className="login-card">
      <Logo />
      <div className="login-heading">
        <h1>LIMPYO SLSU</h1>
        <p>Digital Monitoring and Impact Assessment System for Single-Use Food Service Items</p>
        <RibbonBadge />
      </div>
      <form onSubmit={submit} noValidate>
        <label htmlFor="email">University email</label>
        <div className={`field ${status === "error" ? "field-error" : ""}`}>
          <Icon name="mail" size={18} />
          <input id="email" name="email" type="email" placeholder="name@southernleytestateu.edu.ph" autoComplete="email" />
        </div>
        <div className="password-row"><label htmlFor="password">Password</label><button type="button" className="text-link" onClick={() => alert("Please contact your system administrator.")}>Forgot password?</button></div>
        <div className={`field ${status === "error" ? "field-error" : ""}`}>
          <Icon name="lock" size={18} />
          <input id="password" name="password" type={showPassword ? "text" : "password"} placeholder="Enter your password" autoComplete="current-password" />
          <button type="button" className="icon-button" aria-label={showPassword ? "Hide password" : "Show password"} onClick={() => setShowPassword(!showPassword)}><Icon name={showPassword ? "eyeOff" : "eye"} size={18} /></button>
        </div>
        {status === "error" && <p className="error-message" role="alert">Wrong email or password</p>}
        <button className="login-button" type="submit" disabled={status === "loading"}>
          {status === "loading" && <span className="spinner" />} {status === "loading" ? "Logging in..." : "Log in"}
        </button>
      </form>
      <p className="access-note"><Icon name="shield" size={15} /> Access is limited to authorized university personnel.</p>
      <button className="demo-link" onClick={onSuccess}>View sample dashboard</button>
    </div>
    <div className="gold-swoosh" />
  </main>;
}

const menuItems = ["Dashboard", "Activity Monitoring", "Single-Use Item Tracking", "Policy Compliance", "Environmental Impact", "GAD Analytics", "Reports", "Campus Performance", "GAD Import", "Settings"];
const menuIcons: IconName[] = ["bars", "calendar", "recycle", "shield", "leaf", "female", "activity", "bars", "download", "settings"];

function Sidebar({ open, onClose, onLogout }: { open: boolean; onClose: () => void; onLogout: () => void }) {
  return <>
    {open && <button className="sidebar-scrim" onClick={onClose} aria-label="Close menu" />}
    <aside className={`sidebar ${open ? "sidebar-open" : ""}`}>
      <div className="sidebar-brand"><Logo /><button className="mobile-close" onClick={onClose}>×</button></div>
      <nav aria-label="Main navigation">
        {menuItems.map((item, i) => <button key={item} className={`sidebar-item ${i === 0 ? "active" : ""}`}><Icon name={menuIcons[i]} size={19}/><span>{item}</span>{i === 0 && <Icon name="chevron" size={15}/>}</button>)}
      </nav>
      <div className="sidebar-bottom">
        <div className="eco-art"><Icon name="leaf" size={42}/><Icon name="recycle" size={34}/><span>For a cleaner,<br/>greener SLSU</span></div>
        <div className="user-chip"><div className="avatar">AS</div><div><b>Admin (Sample)</b><small>System Administrator</small></div></div>
        <button className="logout" onClick={onLogout}><Icon name="logout" size={18}/> Log out</button>
      </div>
    </aside>
  </>;
}

function Kpi({ icon, label, value, tone }: { icon: IconName; label: string; value: string; tone: string }) {
  return <article className="card kpi"><div className={`kpi-icon ${tone}`}><Icon name={icon} size={25}/></div><div><span>{label}</span><strong>{value}</strong></div></article>;
}

function Skeleton({ className = "" }: { className?: string }) {
  return <div className={`skeleton ${className}`} />;
}

function SexCard({ sex, count, share, items, waste }: { sex: "Women" | "Men"; count: string; share: string; items: string; waste: string }) {
  const women = sex === "Women";
  return <div className={`sex-card ${women ? "women" : "men"}`}>
    <div className="sex-head"><span><Icon name={women ? "female" : "male"} size={22}/>{sex}</span><b>{share}</b></div>
    <strong>{count}</strong><small>Participants</small>
    <div className="sex-metrics"><span><small>Items Avoided</small><b>{items}</b></span><span><small>Waste Prevented</small><b>{waste}</b></span></div>
  </div>;
}

const itemRows = [
  ["Plastic food containers", "20,000"], ["Styrofoam food containers", "8,000"],
  ["Disposable plates and bowls", "15,000"], ["Plastic spoons, forks and knives", "18,000"],
  ["Plastic cups and drinking glasses", "12,000"], ["Plastic straws", "6,000"],
  ["Disposable beverage bottles", "5,000"], ["Other disposable food service items", "1,000"],
];
const bars = [
  ["Containers", 28000, "28k"], ["Utensils", 18000, "18k"], ["Plates & bowls", 15000, "15k"],
  ["Cups & glasses", 12000, "12k"], ["Straws", 6000, "6k"], ["Bottles", 5000, "5k"], ["Other", 1000, "1k"],
];
const campuses = [["Main Campus", 98], ["Tomas Oppus", 96], ["Bontoc", 95], ["San Juan", 94], ["Hinunangan", 97], ["Maasin City", 96]] as const;

function Donut() {
  return <div className="donut-wrap">
    <div className="donut" title="Women: 7,500 (60%) • Men: 5,000 (40%)"><div><strong>12,500</strong><span>Participants</span></div></div>
    <div className="legend"><span><i className="purple"/> <b>Women</b> 60% (7,500)</span><span><i className="blue"/> <b>Men</b> 40% (5,000)</span></div>
  </div>;
}

function Dashboard({ onLogout }: { onLogout: () => void }) {
  const [sidebar, setSidebar] = useState(false);
  const [loading, setLoading] = useState(false);
  const [empty, setEmpty] = useState(false);
  const [toast, setToast] = useState(false);
  const changeFilter = (value?: string) => {
    setLoading(true);
    setEmpty(false);
    window.setTimeout(() => { setLoading(false); setEmpty(value === "empty"); }, 800);
  };
  const exportCsv = () => { setToast(true); window.setTimeout(() => setToast(false), 2200); };
  return <div className="dashboard-shell">
    <Sidebar open={sidebar} onClose={() => setSidebar(false)} onLogout={onLogout}/>
    <div className="dashboard-main">
      <div className="mobile-top"><button onClick={() => setSidebar(true)} aria-label="Open menu"><Icon name="menu"/></button><Logo compact/><span>Dashboard</span></div>
      <header className="hero-banner" style={{ "--campus": `url(${campusImage})` } as React.CSSProperties}>
        <div className="hero-content"><Logo/><div className="hero-divider"/><div><span>Development of</span><h1>LIMPYO SLSU</h1><p>Digital Monitoring and Impact Assessment System for Single-Use Food Service Items</p></div></div>
        <RibbonBadge/><Icon name="leaf" size={30} className="hero-leaf"/><div className="hero-swoosh"/>
      </header>
      <section className="toolbar">
        <div className="page-title"><span><Icon name="bars"/></span><div><small>OVERVIEW</small><h2>University-wide Dashboard</h2></div></div>
        <div className="filters">
          <label><span>Campus</span><select aria-label="Campus" onChange={(e) => changeFilter(e.target.value)}><option>All Campuses</option><option>Main Campus</option><option value="empty">No activity sample</option></select></label>
          <label><span>Date range</span><input aria-label="Date range" defaultValue="Jan 1, 2026 to Nov 30, 2026" onBlur={() => changeFilter()}/></label>
          <button className="outline-button" onClick={exportCsv}><Icon name="download" size={17}/> Export CSV</button>
        </div>
      </section>
      {loading ? <LoadingDashboard/> : empty ? <EmptyState onReset={() => changeFilter()}/> : <DashboardContent/>}
    </div>
    {toast && <div className="toast" role="status"><span><Icon name="check" size={16}/></span> Report downloaded</div>}
  </div>;
}

function LoadingDashboard() {
  return <div aria-label="Loading dashboard" className="loading-dashboard">
    <div className="kpi-grid">{Array.from({length: 6}, (_, i) => <div className="card loading-card" key={i}><Skeleton className="circle"/><div><Skeleton/><Skeleton className="short"/></div></div>)}</div>
    <div className="row-three">{Array.from({length: 3}, (_, i) => <div className="card loading-panel" key={i}><Skeleton/><Skeleton className="block"/></div>)}</div>
    <div className="row-three">{Array.from({length: 3}, (_, i) => <div className="card loading-panel tall" key={i}><Skeleton/><Skeleton className="block"/></div>)}</div>
  </div>;
}

function EmptyState({ onReset }: { onReset: () => void }) {
  return <div className="card empty-state"><div><Icon name="activity" size={42}/></div><h3>No monitored activities for this period</h3><p>Try changing the selected campus or date range to view monitoring data.</p><button className="primary-button" onClick={onReset}>Reset filters</button></div>;
}

function DashboardContent() {
  return <div className="dashboard-content">
    <section className="kpi-grid" aria-label="Key metrics">
      <Kpi icon="calendar" label="Activities Monitored" value="150" tone="green"/>
      <Kpi icon="people" label="Total Participants" value="12,500" tone="blue"/>
      <Kpi icon="female" label="Women Participants" value="7,500 (60%)" tone="purple"/>
      <Kpi icon="male" label="Men Participants" value="5,000 (40%)" tone="sky"/>
      <Kpi icon="leaf" label="Single-Use Items Avoided" value="85,000" tone="green"/>
      <Kpi icon="recycle" label="Estimated Waste Prevented" value="620 kg" tone="lavender"/>
    </section>
    <section className="row-feature">
      <article className="card gad-card">
        <div className="gold-header"><div><Icon name="female"/><Icon name="male"/></div><h3>GAD Highlight: Participation and Environmental Contribution</h3></div>
        <div className="sex-grid"><SexCard sex="Women" count="7,500" share="60%" items="51,000" waste="372 kg"/><SexCard sex="Men" count="5,000" share="40%" items="34,000" waste="248 kg"/></div>
        <p className="footnote">Split by sex is allocated by participant share.</p>
      </article>
      <article className="card chart-card"><CardTitle title="Participants Distribution by Sex"/><Donut/></article>
      <article className="card compliance"><CardTitle title="Overall Compliance Rate"/><div className="shield-icon"><Icon name="shield" size={42}/><Icon name="check" size={20}/></div><strong>96%</strong><span>UNIVERSITY-WIDE</span><div className="progress"><i style={{width: "96%"}}/></div><Icon name="leaf" size={115} className="watermark"/></article>
    </section>
    <section className="row-three bottom-row">
      <article className="card item-list"><CardTitle title="Single-Use Food Service Items Monitored" subtitle="Items Avoided"/>
        <div>{itemRows.map(([label, count], i) => <div className="list-row" key={label}><span className="mini-icon">{i % 2 ? "◇" : "○"}</span><span>{label}</span><b>{count}</b></div>)}</div>
        <div className="total-row"><span>TOTAL SINGLE-USE ITEMS AVOIDED</span><b>85,000</b></div>
      </article>
      <article className="card bar-card"><CardTitle title="Single-Use Items Avoided by Category"/>
        <div className="bar-chart">{bars.map(([label, value, display], i) => <div className="bar-column" key={label} title={`${label}: ${Number(value).toLocaleString()} items`}><b>{display}</b><div className={`bar b${i}`} style={{height: `${Math.max(8, Number(value) / 170)}px`}}/><span>{String(label).replace(" & ", "\n& ")}</span></div>)}</div>
        <p className="chart-note">Hover over each bar for exact totals</p>
      </article>
      <article className="card campus-card"><CardTitle title="Compliance Performance by Campus" subtitle="Policy compliance rate"/>
        <div className="campus-list">{campuses.map(([name, value]) => <div className="campus-progress" key={name}><div><span>{name}</span><b>{value}%</b></div><div className="progress"><i style={{width: `${value}%`}}/></div></div>)}</div>
        <div className="campus-average"><Icon name="check" size={18}/><span>University average</span><b>96%</b></div>
      </article>
    </section>
    <section className="impact-strip">
      <div className="impact-title"><span><Icon name="leaf" size={27}/></span><div><small>ENVIRONMENTAL IMPACT</small><b>Collective progress</b></div></div>
      <Impact icon="recycle" label="Total Waste Prevented" value="620 kg"/>
      <Impact icon="leaf" label="Total Items Avoided" value="85,000"/>
      <Impact icon="activity" label="Reduction from Baseline" value="↓ 35%"/>
    </section>
  </div>;
}

function CardTitle({ title, subtitle }: { title: string; subtitle?: string }) {
  return <div className="card-title"><div><h3>{title}</h3>{subtitle && <span>{subtitle}</span>}</div><button aria-label={`More options for ${title}`}>•••</button></div>;
}

function Impact({ icon, label, value }: { icon: IconName; label: string; value: string }) {
  return <div className="impact-metric"><span><Icon name={icon}/></span><div><small>{label}</small><b>{value}</b></div></div>;
}

export default function App() {
  const [screen, setScreen] = useState<"login" | "dashboard">("login");
  useEffect(() => { document.title = screen === "login" ? "Login | LIMPYO SLSU" : "Dashboard | LIMPYO SLSU"; }, [screen]);
  return screen === "login" ? <Login onSuccess={() => setScreen("dashboard")}/> : <Dashboard onLogout={() => setScreen("login")}/>;
}
