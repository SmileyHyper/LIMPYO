import { useState, type ReactNode } from "react";
import campusImage from "../assets/slsu-campus.png";
import { Link, usePage } from "@inertiajs/react";
import { usePwaInstall } from "../Hooks/usePwaInstall";

type IconName = "activity" | "building" | "calendar" | "chart" | "chevron" | "download" | "file" | "grid" | "leaf" | "logout" | "menu" | "recycle" | "settings" | "shield";

const paths: Record<IconName, ReactNode> = {
  activity: <><path d="M4 19V5m0 14h16"/><path d="m7 15 3-4 3 2 5-7"/></>,
  building: <><path d="M3 21h18M5 21V7l7-4 7 4v14"/><path d="M9 9h.01M15 9h.01M9 13h.01M15 13h.01M10 21v-4h4v4"/></>,
  calendar: <><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></>,
  chart: <><path d="M3 3v18h18"/><path d="m7 14 4-4 3 3 6-7"/></>,
  chevron: <path d="m9 18 6-6-6-6"/>,
  download: <><path d="M12 3v12m0 0 4-4m-4 4-4-4"/><path d="M5 20h14"/></>,
  file: <><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8Z"/><path d="M14 2v6h6M8 13h8M8 17h8"/></>,
  grid: <><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></>,
  leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
  logout: <><path d="M10 17l5-5-5-5m5 5H3"/><path d="M14 4h5a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2h-5"/></>,
  menu: <path d="M4 7h16M4 12h16M4 17h16"/>,
  recycle: <><path d="m7 19-3-5 3-5m-3 5h7"/><path d="m9 5 3-2 4 3-2 3"/><path d="m18 9 3 5-3 5h-5"/></>,
  settings: <><circle cx="12" cy="12" r="3"/><path d="M19 13.5v-3l-2-.7-.6-1.4.9-1.9-2.1-2.1-1.9.9-1.4-.6L11.2 3h-3l-.7 2-1.4.6-1.9-.9-2.1 2.1.9 1.9-.6 1.4-2 .7v3l2 .7.6 1.4-.9 1.9 2.1 2.1 1.9-.9 1.4.6.7 2h3l.7-2 1.4-.6 1.9.9 2.1-2.1-.9-1.9.6-1.4 2-.7Z"/></>,
  shield: <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/>,
};

function Icon({ name, size = 20 }: { name: IconName; size?: number }) {
  return <svg aria-hidden="true" width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Logo({ compact = false }: { compact?: boolean }) {
  return <div className={`logo ${compact ? "logo-compact" : ""}`} aria-label="LIMPYO SLSU">
    <div className="logo-mark"><Icon name="leaf" size={compact ? 19 : 26} /><span>SLSU</span></div>
    {!compact && <div><b>LIMPYO</b><small>Southern Leyte State University</small></div>}
  </div>;
}

const menuGroups: { label: string; items: { label: string; routeName: string; icon: IconName }[] }[] = [
  { label: "Monitoring", items: [
    { label: "Dashboard", routeName: "dashboard", icon: "grid" },
    { label: "Activity Monitoring", routeName: "activities.index", icon: "calendar" },
    { label: "Single-Use Item Tracking", routeName: "tracking.index", icon: "recycle" },
    { label: "Campus Performance", routeName: "campus-performance.index", icon: "building" },
    { label: "Environmental Impact", routeName: "environmental-impact.index", icon: "leaf" },
  ] },
  { label: "Analytics", items: [
    { label: "GAD Analytics", routeName: "gad.analytics", icon: "chart" },
    { label: "Reports", routeName: "reports.index", icon: "file" },
    { label: "Policy Compliance", routeName: "compliance.index", icon: "shield" },
  ] },
  { label: "Admin", items: [
    { label: "GAD Import", routeName: "gad-import.index", icon: "download" },
    { label: "Settings", routeName: "profile.edit", icon: "settings" },
  ] },
];

function initials(name: string) {
  const words = name.trim().split(/\s+/).filter(Boolean);
  return words.length > 1 ? `${words[0][0]}${words[words.length - 1][0]}`.toUpperCase() : (words[0]?.slice(0, 2) ?? "U").toUpperCase();
}

function Sidebar({ open, onClose, selected, user }: { open: boolean; onClose: () => void; selected: string; user: any }) {
  const { isInstallable, installPwa } = usePwaInstall();
  return <>
    {open && <button className="sidebar-scrim" onClick={onClose} aria-label="Close menu" />}
    <aside className={`sidebar ${open ? "sidebar-open" : ""}`}>
      <div className="sidebar-brand"><Logo /><button className="mobile-close" onClick={onClose} aria-label="Close menu">×</button></div>
      <nav aria-label="Main navigation">
        {menuGroups.map((group) => <div className="sidebar-group" key={group.label}>
          <p className="sidebar-group-label">{group.label}</p>
          {group.items.filter((item) => item.label !== "GAD Import" || user.is_admin).map((item) => <Link key={item.routeName} href={route(item.routeName)} className={`sidebar-item ${selected === item.label ? "active" : ""}`} aria-current={selected === item.label ? "page" : undefined} onClick={onClose}>
            <Icon name={item.icon} size={18}/><span>{item.label}</span>{selected === item.label && <i className="sidebar-active-dot"/>}
          </Link>)}
        </div>)}
      </nav>
      <div className="sidebar-bottom">
        {isInstallable && (
            <button onClick={installPwa} className="sidebar-item w-full text-left">
                <Icon name="download" size={18}/><span>Install App</span>
            </button>
        )}
        <div className="eco-art"><Icon name="leaf" size={42}/><Icon name="recycle" size={34}/><span>For a cleaner,<br/>greener SLSU</span></div>
        <div className="user-chip"><div className="avatar">{initials(user.name)}</div><div><b>{user.name}</b><small>{user.email}</small></div></div>
        <Link href={route("logout")} method="post" as="button" className="logout"><Icon name="logout" size={18}/> Log out</Link>
      </div>
    </aside>
  </>;
}

export default function AuthenticatedLayout({ children, selected = "Dashboard" }) {
  const user = usePage().props.auth.user;
  const [sidebarOpen, setSidebarOpen] = useState(false);

  return <div className="dashboard-shell min-h-screen">
    <Sidebar open={sidebarOpen} onClose={() => setSidebarOpen(false)} selected={selected} user={user}/>
    <div className="dashboard-main">
      <div className="mobile-top">
        <button onClick={() => setSidebarOpen(true)} aria-label="Open menu"><Icon name="menu"/></button>
        <span>{selected}</span>
      </div>
      {selected === "Dashboard" && <header className="hero-banner" style={{ "--campus": `url(${campusImage})` } as React.CSSProperties}>
        <div className="hero-content"><div><span>UNIVERSITY MONITORING</span><h1>Environmental progress, at a glance</h1><p>Track campus activities, single-use items and impact.</p></div></div>
        <div className="hero-actions"><Link href={route("activities.index")} className="hero-view-activities">View activities</Link><Link href={`${route("activities.index")}?add=1`} className="hero-add-activity"><span aria-hidden="true">+</span> Add activity</Link></div>
        <div className="hero-swoosh"/>
      </header>}
      <main>{children}</main>
    </div>
  </div>;
}
