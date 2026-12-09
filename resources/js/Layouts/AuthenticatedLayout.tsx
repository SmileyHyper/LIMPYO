import { ReactNode, useState } from "react";
import campusImage from "../assets/slsu-campus.png";
import { Link, usePage } from "@inertiajs/react";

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

const menuItems: { label: string; routeName: string; icon: IconName }[] = [
  { label: "Dashboard", routeName: "dashboard", icon: "bars" },
  { label: "Activity Monitoring", routeName: "activities.index", icon: "calendar" },
  { label: "Single-Use Item Tracking", routeName: "tracking.index", icon: "recycle" },
  { label: "Policy Compliance", routeName: "compliance.index", icon: "shield" },
  { label: "Environmental Impact", routeName: "environmental-impact.index", icon: "leaf" },
  { label: "GAD Analytics", routeName: "gad.analytics", icon: "activity" },
  { label: "Reports", routeName: "reports.index", icon: "activity" },
  { label: "Campus Performance", routeName: "campus-performance.index", icon: "bars" },
  { label: "GAD Import", routeName: "gad-import.index", icon: "download" },
  { label: "Settings", routeName: "profile.edit", icon: "settings" },
];

function Sidebar({ open, onClose, selected, user }: { open: boolean; onClose: () => void; selected: string; user: any }) {
  return <>
    {open && <button className="sidebar-scrim" onClick={onClose} aria-label="Close menu" />}
    <aside className={`sidebar ${open ? "sidebar-open" : ""}`}>
      <div className="sidebar-brand"><Logo /><button className="mobile-close" onClick={onClose}>×</button></div>
      <nav aria-label="Main navigation">
        {menuItems.map((item) => (
          <Link
            key={item.routeName}
            href={route(item.routeName)}
            className={`sidebar-item ${selected === item.label ? "active" : ""}`}
            aria-current={selected === item.label ? "page" : undefined}
            onClick={onClose}
          >
            <Icon name={item.icon} size={19}/>
            <span>{item.label}</span>
            {selected === item.label && <Icon name="chevron" size={15}/>}
          </Link>
        ))}
      </nav>
      <div className="sidebar-bottom">
        <div className="eco-art"><Icon name="leaf" size={42}/><Icon name="recycle" size={34}/><span>For a cleaner,<br/>greener SLSU</span></div>
        <div className="user-chip">
            <div className="avatar">{user.name.substring(0, 2).toUpperCase()}</div>
            <div><b>{user.name}</b><small>{user.email}</small></div>
        </div>
        <Link href={route('logout')} method="post" as="button" className="logout">
            <Icon name="logout" size={18}/> Log out
        </Link>
      </div>
    </aside>
  </>;
}

export default function AuthenticatedLayout({ header, children, selected = "Dashboard" }) {
    const user = usePage().props.auth.user;
    const [sidebarOpen, setSidebarOpen] = useState(false);

    return (
        <div className="dashboard-shell min-h-screen">
            <Sidebar
                open={sidebarOpen}
                onClose={() => setSidebarOpen(false)}
                selected={selected}
                user={user}
            />

            <div className="dashboard-main">
                <div className="mobile-top">
                    <button onClick={() => setSidebarOpen(true)} aria-label="Open menu"><Icon name="menu"/></button>
                    <Logo compact/>
                    <span>{selected}</span>
                    <Link href={route('logout')} method="post" as="button" className="mobile-logout" aria-label="Log out">
                        <Icon name="logout" size={19}/>
                    </Link>
                </div>

                <header className="hero-banner" style={{ "--campus": `url(${campusImage})` } as React.CSSProperties}>
                    <div className="hero-content">
                        <Logo/>
                        <div className="hero-divider"/>
                        <div>
                            <span>Development of</span>
                            <h1>LIMPYO SLSU</h1>
                            <p>Digital Monitoring and Impact Assessment System for Single-Use Food Service Items</p>
                        </div>
                    </div>
                    <Link href={route('logout')} method="post" as="button" className="hero-logout">
                        <Icon name="logout" size={16}/> Log out
                    </Link>
                    <Icon name="leaf" size={30} className="hero-leaf"/>
                    <div className="hero-swoosh"/>
                </header>

                <main>{children}</main>
            </div>
        </div>
    );
}
