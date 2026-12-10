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
      <RibbonBadge />
      <header className="login-intro">
        <h1>Welcome back</h1>
        <p>Sign in with your university account to continue to LIMPYO SLSU.</p>
      </header>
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

function Sidebar({ open, onClose, onLogout, selected, onSelect }: { open: boolean; onClose: () => void; onLogout: () => void; selected: string; onSelect: (item: string) => void }) {
  return <>
    {open && <button className="sidebar-scrim" onClick={onClose} aria-label="Close menu" />}
    <aside className={`sidebar ${open ? "sidebar-open" : ""}`}>
      <div className="sidebar-brand"><Logo /><button className="mobile-close" onClick={onClose}>×</button></div>
      <nav aria-label="Main navigation">
        {menuItems.map((item, i) => <button key={item} onClick={() => { onSelect(item); onClose(); }} className={`sidebar-item ${selected === item ? "active" : ""}`}><Icon name={menuIcons[i]} size={19}/><span>{item}</span>{selected === item && <Icon name="chevron" size={15}/>}</button>)}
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
  const [selected, setSelected] = useState("Dashboard");
  const [loading, setLoading] = useState(false);
  const [empty, setEmpty] = useState(false);
  const [toast, setToast] = useState("");
  const [launchActivityForm, setLaunchActivityForm] = useState(false);
  const changeFilter = (value?: string) => {
    setLoading(true);
    setEmpty(false);
    window.setTimeout(() => { setLoading(false); setEmpty(value === "empty"); }, 800);
  };
  const notify = (message: string) => { setToast(message); window.setTimeout(() => setToast(""), 2200); };
  const exportCsv = () => notify("Report downloaded");
  return <div className={`dashboard-shell ${selected === "Activity Monitoring" ? "activity-shell" : ""}`}>
    <Sidebar open={sidebar} onClose={() => setSidebar(false)} onLogout={onLogout} selected={selected} onSelect={setSelected}/>
    <div className="dashboard-main">
      <div className="mobile-top"><button onClick={() => setSidebar(true)} aria-label="Open menu"><Icon name="menu"/></button><Logo compact/><span>{selected}</span><button className="mobile-logout" onClick={onLogout} aria-label="Log out"><Icon name="logout" size={19}/></button></div>
      {selected !== "Activity Monitoring" && <header className="hero-banner" style={{ "--campus": `url(${campusImage})` } as React.CSSProperties}>
        <div className="hero-content"><div><span>University monitoring</span><h1>Environmental progress, at a glance</h1><p>Track campus activities, single-use items and impact across all SLSU campuses.</p></div></div>
        {selected === "Dashboard" && <div className="hero-actions"><button className="hero-view-activities" onClick={() => setSelected("Activity Monitoring")}>View activities</button><button className="hero-add-activity" onClick={() => { setSelected("Activity Monitoring"); setLaunchActivityForm(true); }}>+ &nbsp; Add activity</button></div>}
        <Icon name="leaf" size={30} className="hero-leaf"/><div className="hero-swoosh"/>
      </header>}
      {selected === "Dashboard" ? <><section className="toolbar">
        <div className="page-title"><span><Icon name="bars"/></span><div><small>OVERVIEW</small><h2>University-wide Dashboard</h2></div></div>
        <div className="filters">
          <label><span>Campus</span><select aria-label="Campus" onChange={(e) => changeFilter(e.target.value)}><option>All Campuses</option><option>Main Campus</option><option value="empty">No activity sample</option></select></label>
          <label><span>Date range</span><input aria-label="Date range" defaultValue="Jan 1, 2026 to Nov 30, 2026" onBlur={() => changeFilter()}/></label>
          <button className="outline-button" onClick={exportCsv}><Icon name="download" size={17}/> Export CSV</button>
        </div>
      </section>
      {loading ? <LoadingDashboard/> : empty ? <EmptyState onReset={() => changeFilter()}/> : <DashboardContent/>}
      </> : <ModulePage name={selected} notify={notify} openNewActivity={launchActivityForm} onActivityFormOpened={() => setLaunchActivityForm(false)}/>}
    </div>
    {toast && <div className="toast" role="status"><span><Icon name="check" size={16}/></span> {toast}</div>}
  </div>;
}

const moduleInfo: Record<string, { icon: IconName; eyebrow: string; description: string; action: string }> = {
  "Activity Monitoring": { icon: "calendar", eyebrow: "PROGRAM MONITORING", description: "Record and review university activities that support the reduction of single-use food service items.", action: "Add activity" },
  "Single-Use Item Tracking": { icon: "recycle", eyebrow: "ITEM INVENTORY", description: "Track avoided disposable items by category, campus, and reporting period.", action: "Record items" },
  "Policy Compliance": { icon: "shield", eyebrow: "POLICY OVERSIGHT", description: "Review compliance checks, findings, and corrective actions across SLSU campuses.", action: "New assessment" },
  "Environmental Impact": { icon: "leaf", eyebrow: "IMPACT MEASUREMENT", description: "Measure waste prevention and compare environmental outcomes against the university baseline.", action: "Add impact record" },
  "GAD Analytics": { icon: "female", eyebrow: "GENDER & DEVELOPMENT", description: "Explore equitable participation and environmental contribution using sex-disaggregated data.", action: "Generate analysis" },
  "Reports": { icon: "activity", eyebrow: "REPORTING CENTER", description: "Prepare downloadable monitoring, compliance, environmental, and GAD reports.", action: "Create report" },
  "Campus Performance": { icon: "bars", eyebrow: "CAMPUS COMPARISON", description: "Compare campus-level participation, item reduction, and policy compliance results.", action: "Export comparison" },
  "GAD Import": { icon: "download", eyebrow: "DATA IMPORT", description: "Import validated participant records with the required sex-disaggregated fields.", action: "Choose CSV file" },
  "Settings": { icon: "settings", eyebrow: "SYSTEM SETTINGS", description: "Configure reporting preferences, alerts, units, and dashboard defaults.", action: "Save changes" },
};

const activityRows = [
  ["Orientation", "Main Campus", "Dec 9, 2026", "50", "Scheduled"],
  ["Seminar", "Main Campus", "Dec 9, 2026", "100", "Scheduled"],
];

function ModulePage({ name, notify, openNewActivity = false, onActivityFormOpened = () => {} }: { name: string; notify: (message: string) => void; openNewActivity?: boolean; onActivityFormOpened?: () => void }) {
  const info = moduleInfo[name];
  const [search, setSearch] = useState("");
  const [status, setStatus] = useState("All statuses");
  const [activities, setActivities] = useState(activityRows);
  const [showActivityForm, setShowActivityForm] = useState(false);
  useEffect(() => { if (openNewActivity && name === "Activity Monitoring") { setShowActivityForm(true); onActivityFormOpened(); } }, [openNewActivity, name]);
  const [fileName, setFileName] = useState("");
  const [settings, setSettings] = useState({ alerts: true, summaries: true, compact: false });
  const filteredActivities = activities.filter((row) =>
    row.join(" ").toLowerCase().includes(search.toLowerCase()) &&
    (status === "All statuses" || row[4] === status)
  );
  const runAction = () => {
    if (name === "Activity Monitoring") setShowActivityForm(true);
    else if (name === "Reports" || name === "Campus Performance") notify(name === "Reports" ? "Report prepared for download" : "Comparison exported");
    else if (name === "Settings") notify("Settings saved");
    else if (name !== "GAD Import") notify(`${info.action.replace(/^(Add|New|Record|Generate) /, "")} saved`);
  };

  return <section className={`module-page ${name === "Activity Monitoring" ? "activity-page" : ""}`}>
    {name === "Activity Monitoring" && <div className="activity-topbar"><div><span>Monitoring</span><b>/</b><strong>Activity Monitoring</strong></div><time>{new Date().toLocaleDateString("en-US", { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</time></div>}
    <div className="module-heading">
      {name === "Activity Monitoring" ? <div className="activity-page-title"><h1>Activity Monitoring</h1><p>Track program activities and participation across SLSU campuses.</p></div> : <div className="page-title"><span><Icon name={info.icon}/></span><div><small>{info.eyebrow}</small><h2>{name}</h2><p>{info.description}</p></div></div>}
      {name === "Activity Monitoring" ? <div className="activity-page-actions"><button className="activity-export" onClick={() => notify("Activity report exported")}><Icon name="download" size={16}/> Export</button><button className="module-action" onClick={runAction}>+ {info.action}</button></div> : name !== "GAD Import" && <button className="module-action" onClick={runAction}>+ {info.action}</button>}
    </div>
    {name === "Activity Monitoring" && <ActivityModule search={search} setSearch={setSearch} status={status} setStatus={setStatus} rows={filteredActivities} totalRows={activities} notify={notify} onAdd={() => setShowActivityForm(true)} onDelete={(activity) => { setActivities((current) => current.filter((row) => row[0] !== activity)); notify("Activity deleted"); }}/>} 
    {showActivityForm && name === "Activity Monitoring" && <ActivityForm onClose={() => setShowActivityForm(false)} onSave={(row) => { setActivities((current) => [row, ...current]); setShowActivityForm(false); notify("Activity added successfully"); }}/>}
    {name === "Single-Use Item Tracking" && <TrackingModule notify={notify}/>}
    {name === "Policy Compliance" && <ComplianceModule notify={notify}/>}
    {name === "Environmental Impact" && <ImpactModule/>}
    {name === "GAD Analytics" && <GadModule/>}
    {name === "Reports" && <ReportsModule notify={notify}/>}
    {name === "Campus Performance" && <CampusModule/>}
    {name === "GAD Import" && <ImportModule fileName={fileName} setFileName={setFileName} notify={notify}/>}
    {name === "Settings" && <SettingsModule settings={settings} setSettings={setSettings}/>}
  </section>;
}

function ModuleStats({ items }: { items: Array<[IconName, string, string, string]> }) {
  return <div className="module-stats">{items.map(([icon, label, value, tone]) =>
    <Kpi key={label} icon={icon} label={label} value={value} tone={tone}/>)}</div>;
}

function ActivityModule({ search, setSearch, status, setStatus, rows, totalRows, notify, onAdd, onDelete }: {
  search: string; setSearch: (value: string) => void; status: string; setStatus: (value: string) => void;
  rows: string[][]; totalRows: string[][]; notify: (message: string) => void; onAdd: () => void; onDelete: (activity: string) => void;
}) {
  const completed = totalRows.filter((row) => row[4] === "Completed").length;
  const inReview = totalRows.filter((row) => row[4] === "In review").length;
  const scheduled = totalRows.filter((row) => row[4] === "Scheduled").length;
  const participants = totalRows.reduce((sum, row) => sum + (Number(row[3].replaceAll(",", "")) || 0), 0);
  const today = new Date().toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" });
  const tabs = [["All statuses", "All", totalRows.length], ["Scheduled", "Scheduled", scheduled], ["In review", "In review", inReview], ["Completed", "Completed", completed]];
  return <>
    <div className="activity-summary"><article className="activity-metric activity-metric-primary"><span>Total activities</span><strong>{totalRows.length}</strong><small>{participants.toLocaleString()} participants in total</small></article><article className="activity-metric"><span><i className="dot scheduled-dot"/>Scheduled</span><strong>{scheduled}</strong><small>{scheduled === totalRows.length ? "Both set for today" : `${scheduled} upcoming activities`}</small></article><article className="activity-metric"><span><i className="dot review-dot"/>In review</span><strong>{inReview}</strong><small>{inReview === 0 ? "Nothing awaiting review" : "Needs your attention"}</small></article><article className="activity-metric"><span><i className="dot completed-dot"/>Completed</span><strong>{completed}</strong><small>{completed} of {totalRows.length} activities</small></article></div>
    <div className="activity-content-grid"><article className="card activity-list-card"><div className="activity-list-toolbar"><div className="activity-tabs" role="tablist" aria-label="Filter activities by status">{tabs.map(([value, label, count]) => <button key={value} role="tab" aria-selected={status === value} className={status === value ? "selected" : ""} onClick={() => setStatus(value)}>{label}<span>{count}</span></button>)}</div><input aria-label="Search activities or campus" value={search} onChange={(e) => setSearch(e.target.value)} placeholder="Search activities or campus"/></div>
      <div className="activity-table-wrap"><table className="activity-table"><thead><tr><th>Activity</th><th>Date</th><th>Participants</th><th>Status</th><th>Action</th></tr></thead><tbody>{rows.map((row) => <tr key={row[0]}><td><div className="activity-name-cell"><span>{row[0].slice(0, 1).toUpperCase()}</span><div><b>{row[0]}</b><small>{row[1]}</small></div></div></td><td><b>{row[2]}</b>{row[2] === today && <small className="today-label">Today</small>}</td><td className="participant-cell">{row[3]}</td><td><StatusBadge value={row[4]}/></td><td><div className="activity-actions"><button className="activity-view-button" onClick={() => notify(`${row[0]} opened`)}>View</button><button className="activity-delete-button" aria-label={`Delete ${row[0]}`} onClick={() => onDelete(row[0])}>Delete</button></div></td></tr>)}</tbody></table>{rows.length === 0 && <div className="table-empty">No activities match these filters.</div>}</div><footer className="activity-table-footer">Showing {rows.length} of {totalRows.length} activities</footer>
    </article><aside className="activity-insights"><article className="card activity-side-card"><h3>Today’s schedule</h3><div className="today-schedule"><span><small>{new Date().toLocaleDateString("en-US", { month: "short" })}</small><b>{new Date().getDate()}</b></span><div>{totalRows.filter((row) => row[2] === today).map((row) => <p key={row[0]}><b>{row[0]}</b> · {row[1]}</p>)}{!totalRows.some((row) => row[2] === today) && <p>No activities scheduled today</p>}</div></div></article><article className="card activity-side-card"><h3>Participants by activity</h3>{totalRows.map((row) => <div className="participant-bar" key={row[0]}><div><span>{row[0]}</span><b>{row[3]}</b></div><i><span style={{ width: `${participants ? Math.max(8, Number(row[3].replaceAll(",", "")) / participants * 100) : 0}%` }}/></i></div>)}</article></aside></div>
  </>;
}

function ActivityForm({ onClose, onSave }: { onClose: () => void; onSave: (row: string[]) => void }) {
  const [error, setError] = useState("");
  const [previewName, setPreviewName] = useState("");
  const [previewCampus, setPreviewCampus] = useState("");
  const [previewDate, setPreviewDate] = useState(new Date().toISOString().slice(0, 10));
  const [previewParticipants, setPreviewParticipants] = useState("0");
  const [previewStatus, setPreviewStatus] = useState("Scheduled");
  useEffect(() => {
    const previous = document.activeElement as HTMLElement | null;
    document.getElementById("activity-name")?.focus();
    const onKey = (event: KeyboardEvent) => { if (event.key === "Escape") onClose(); };
    document.addEventListener("keydown", onKey);
    return () => { document.removeEventListener("keydown", onKey); previous?.focus(); };
  }, [onClose]);
  const submit = (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const data = new FormData(event.currentTarget);
    const count = Number(data.get("participants"));
    if (!Number.isInteger(count) || count < 0) { setError("Enter a whole number of 0 or more."); return; }
    const [year, month, day] = String(data.get("date")).split("-").map(Number);
    const date = new Date(year, month - 1, day).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" });
    onSave([String(data.get("name")).trim(), String(data.get("campus")), date, count.toLocaleString(), String(data.get("status")), String(data.get("notes") || "")]);
  };
  return <div className="activity-overlay" onMouseDown={(event) => { if (event.target === event.currentTarget) onClose(); }}><section className="activity-dialog" role="dialog" aria-modal="true" aria-labelledby="activity-form-title">
    <header className="activity-dialog-header"><div><small>PROGRAM MONITORING</small><h2 id="activity-form-title">Add activity</h2><p>Enter the details for this monitoring record.</p></div><button className="activity-close" type="button" onClick={onClose} aria-label="Close form">×</button></header>
    <form onSubmit={submit}><div className="activity-fields">
      <label className="wide" htmlFor="activity-name">Activity name <em>Required</em><input id="activity-name" name="name" required maxLength={120} placeholder="e.g. Orientation" value={previewName} onChange={(e) => setPreviewName(e.target.value)}/></label>
      <label htmlFor="activity-campus">Campus <em>Required</em><select id="activity-campus" name="campus" required value={previewCampus} onChange={(e) => setPreviewCampus(e.target.value)}><option value="" disabled>Select campus</option>{["Main Campus", "Maasin City", "Bontoc", "San Juan", "Hinunangan"].map((campus) => <option key={campus}>{campus}</option>)}</select></label>
      <label htmlFor="activity-date">Date <em>Required</em><input id="activity-date" name="date" type="date" required value={previewDate} onChange={(e) => setPreviewDate(e.target.value)}/></label>
      <label htmlFor="activity-participants">Expected participants<input id="activity-participants" name="participants" type="number" min="0" step="1" value={previewParticipants} aria-describedby={error ? "participant-error" : undefined} onChange={(e) => { setPreviewParticipants(e.target.value); setError(""); }}/>{error && <small id="participant-error" className="form-error" role="alert">{error}</small>}</label>
      <fieldset className="status-choice"><legend>Status</legend><input type="hidden" name="status" value={previewStatus}/><div>{["Scheduled", "In review", "Completed"].map((value) => <button key={value} type="button" className={previewStatus === value ? "selected" : ""} onClick={() => setPreviewStatus(value)}>{value}</button>)}</div></fieldset>
      <label className="wide" htmlFor="activity-notes">Notes <span>(optional)</span><textarea id="activity-notes" name="notes" placeholder="Add objectives, venue or other details" rows={3}/></label>
      <div className="activity-preview wide"><span>?</span><div><small>Preview in table</small><b>{previewName || "Activity name"}</b><p>{previewCampus || "No campus"} · {new Date(`${previewDate}T00:00:00`).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" })} · {Number(previewParticipants || 0).toLocaleString()} participants</p></div><StatusBadge value={previewStatus}/></div>
    </div><footer className="activity-dialog-footer"><button type="button" className="activity-cancel" onClick={onClose}>Cancel</button><button className="activity-save" type="submit">✓ &nbsp;Save activity</button></footer></form>
  </section></div>;
}

function StatusBadge({ value }: { value: string }) {
  return <span className={`status-badge ${value.toLowerCase().replace(" ", "-")}`}>{value}</span>;
}

function TrackingModule({ notify }: { notify: (message: string) => void }) {
  const [period, setPeriod] = useState("This month");
  return <>
    <ModuleStats items={[["leaf", "Items Avoided", "85,000", "green"], ["recycle", "Top Category", "Containers", "blue"], ["activity", "Monthly Change", "+12.4%", "purple"], ["calendar", "Last Updated", "Today", "lavender"]]}/>
    <div className="module-two-col">
      <article className="card module-card"><div className="table-tools"><div><h3>Item records by category</h3><span>{period} · all campuses</span></div><select value={period} onChange={(e) => setPeriod(e.target.value)}><option>This month</option><option>This quarter</option><option>This year</option></select></div>
        <div className="tracking-list">{itemRows.map(([label, count], i) => <button key={label} onClick={() => notify(`${label}: ${count} avoided`)}><span className="rank">{i + 1}</span><span>{label}<i style={{width: `${100 - i * 8}%`}}/></span><b>{count}</b><Icon name="chevron" size={15}/></button>)}</div>
      </article>
      <article className="card module-card quick-entry"><h3>Quick item entry</h3><p>Add a sample monitoring record to the selected reporting period.</p><label>Campus<select><option>Main Campus</option><option>Bontoc</option><option>San Juan</option></select></label><label>Item category<select>{itemRows.map(([label]) => <option key={label}>{label}</option>)}</select></label><label>Items avoided<input type="number" placeholder="Enter quantity"/></label><button className="primary-button" onClick={() => notify("Item record saved")}>Save item record</button></article>
    </div>
  </>;
}

function ComplianceModule({ notify }: { notify: (message: string) => void }) {
  return <>
    <ModuleStats items={[["shield", "Overall Compliance", "96%", "green"], ["check", "Checks Completed", "144", "blue"], ["activity", "Open Findings", "6", "purple"], ["calendar", "Due This Week", "3", "lavender"]]}/>
    <article className="card module-card"><div className="table-tools"><div><h3>Campus policy checks</h3><span>Latest assessment status</span></div><button className="outline-button" onClick={() => notify("Compliance reminders sent")}>Send reminders</button></div>
      <div className="compliance-grid">{campuses.map(([campus, value], i) => <button key={campus} onClick={() => notify(`${campus} assessment opened`)}><div className="campus-score"><span><Icon name="shield" size={18}/>{campus}</span><b>{value}%</b></div><div className="progress"><i style={{width: `${value}%`}}/></div><small>{i === 3 ? "2 findings require action" : "Assessment is up to date"}</small></button>)}</div>
    </article>
  </>;
}

function ImpactModule() {
  const [metric, setMetric] = useState("Waste prevented");
  const months = [34, 42, 48, 51, 57, 54, 62, 65, 69, 74, 80];
  return <>
    <ModuleStats items={[["recycle", "Waste Prevented", "620 kg", "green"], ["leaf", "Items Avoided", "85,000", "blue"], ["activity", "Baseline Reduction", "35%", "purple"], ["calendar", "Reporting Months", "11", "lavender"]]}/>
    <article className="card module-card impact-chart-card"><div className="table-tools"><div><h3>Environmental impact trend</h3><span>January to November 2026</span></div><select value={metric} onChange={(e) => setMetric(e.target.value)}><option>Waste prevented</option><option>Items avoided</option><option>Baseline reduction</option></select></div>
      <div className="impact-chart">{months.map((value, i) => <div key={i} title={`${["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov"][i]}: ${value} kg`}><b>{value}</b><span style={{height: `${value * 2.5}px`}}/><small>{["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov"][i]}</small></div>)}</div>
    </article>
  </>;
}

function GadModule() {
  const [view, setView] = useState("Participation");
  return <>
    <div className="segmented" role="group" aria-label="GAD data view">{["Participation", "Environmental contribution", "Campus comparison"].map((item) => <button className={view === item ? "active" : ""} onClick={() => setView(item)} key={item}>{item}</button>)}</div>
    <ModuleStats items={[["female", "Women Participants", "7,500 · 60%", "purple"], ["male", "Men Participants", "5,000 · 40%", "blue"], ["people", "Participation Gap", "20 pts", "lavender"], ["leaf", "Women-led Activities", "92", "green"]]}/>
    <div className="module-two-col gad-detail">
      <article className="card module-card"><h3>{view} overview</h3><div className="large-donut"><Donut/></div></article>
      <article className="card module-card"><h3>Contribution by sex</h3><div className="contribution"><SexCard sex="Women" count="7,500" share="60%" items="51,000" waste="372 kg"/><SexCard sex="Men" count="5,000" share="40%" items="34,000" waste="248 kg"/></div><p className="footnote">Symbols and labels are always shown so information is not conveyed by color alone.</p></article>
    </div>
  </>;
}

const reportTypes = [
  ["Monthly Monitoring Summary", "Activities, participants, and item reduction", "calendar"],
  ["Policy Compliance Report", "Campus checks, findings, and actions", "shield"],
  ["Environmental Impact Report", "Waste prevention and baseline reduction", "leaf"],
  ["GAD Participation Report", "Sex-disaggregated participation and impact", "female"],
] as const;

function ReportsModule({ notify }: { notify: (message: string) => void }) {
  return <div className="report-grid">{reportTypes.map(([title, description, icon]) => <article className="card report-card" key={title}><span><Icon name={icon} size={25}/></span><h3>{title}</h3><p>{description}</p><div><select aria-label={`Format for ${title}`}><option>CSV</option><option>PDF</option></select><button onClick={() => notify(`${title} downloaded`)}><Icon name="download" size={16}/> Download</button></div></article>)}</div>;
}

function CampusModule() {
  const [sort, setSort] = useState("Compliance");
  const sorted = [...campuses].sort((a,b) => sort === "Compliance" ? b[1] - a[1] : a[0].localeCompare(b[0]));
  return <article className="card module-card"><div className="table-tools"><div><h3>Campus performance ranking</h3><span>Combined results for the selected reporting period</span></div><select value={sort} onChange={(e) => setSort(e.target.value)}><option>Compliance</option><option>Campus name</option></select></div>
    <div className="campus-ranking">{sorted.map(([campus, value], i) => <div key={campus}><span className="rank">{i + 1}</span><div><b>{campus}</b><small>{(9200 - i * 760).toLocaleString()} items avoided · {140 - i * 11} kg waste prevented</small></div><div className="progress"><i style={{width: `${value}%`}}/></div><strong>{value}%</strong></div>)}</div>
  </article>;
}

function ImportModule({ fileName, setFileName, notify }: { fileName: string; setFileName: (value: string) => void; notify: (message: string) => void }) {
  return <div className="module-two-col import-layout"><article className="card upload-card"><div><Icon name="download" size={35}/></div><h3>Upload participant data</h3><p>Choose a CSV file with campus, activity, participant count, and sex-disaggregated fields.</p><label className="file-button"><input type="file" accept=".csv" onChange={(e) => setFileName(e.target.files?.[0]?.name || "")}/>{fileName ? "Choose a different file" : "Choose CSV file"}</label>{fileName && <><div className="selected-file"><Icon name="check" size={17}/><span><b>{fileName}</b><small>Ready to validate</small></span></div><button className="primary-button" onClick={() => notify("Import validated successfully")}>Validate and import</button></>}</article>
    <article className="card module-card import-guide"><h3>Required CSV columns</h3><p>Use the template structure below to ensure clean and accessible GAD reporting.</p>{["activity_name", "campus", "activity_date", "women_participants", "men_participants", "items_avoided", "waste_prevented_kg"].map((column) => <code key={column}>{column}<Icon name="check" size={14}/></code>)}<button className="outline-button" onClick={() => notify("CSV template downloaded")}><Icon name="download" size={16}/> Download template</button></article></div>;
}

function SettingsModule({ settings, setSettings }: { settings: { alerts: boolean; summaries: boolean; compact: boolean }; setSettings: (value: { alerts: boolean; summaries: boolean; compact: boolean }) => void }) {
  const Toggle = ({ field, title, text }: { field: keyof typeof settings; title: string; text: string }) => <label className="setting-row"><div><b>{title}</b><span>{text}</span></div><input type="checkbox" checked={settings[field]} onChange={(e) => setSettings({...settings, [field]: e.target.checked})}/></label>;
  return <div className="module-two-col settings-layout"><article className="card module-card"><h3>Notifications</h3><Toggle field="alerts" title="Compliance alerts" text="Notify administrators about overdue assessments."/><Toggle field="summaries" title="Weekly summary" text="Send a weekly university monitoring summary."/></article><article className="card module-card"><h3>Dashboard preferences</h3><Toggle field="compact" title="Compact data tables" text="Show more records on each page."/><label className="setting-select"><span>Default campus</span><select><option>All Campuses</option><option>Main Campus</option><option>Bontoc</option></select></label><label className="setting-select"><span>Waste measurement</span><select><option>Kilograms (kg)</option><option>Metric tonnes (t)</option></select></label></article></div>;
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
