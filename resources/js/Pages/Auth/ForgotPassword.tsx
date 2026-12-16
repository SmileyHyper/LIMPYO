import { CSSProperties, FormEvent, ReactNode } from "react";
import campusImage from "../../assets/slsu-campus.png";
import { Head, useForm, Link } from "@inertiajs/react";

type IconName = "leaf" | "mail" | "shield" | "chevron" | "check";

const paths: Record<IconName, ReactNode> = {
  leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z"/><path d="M4 21c3-6 7-9 12-12"/></>,
  mail: <><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></>,
  shield: <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/>,
  chevron: <path d="m9 18 6-6-6-6"/>,
  check: <path d="m5 12 4 4L19 6"/>,
};

function Icon({ name, size = 18, className = "" }: { name: IconName; size?: number; className?: string }) {
  return <svg aria-hidden="true" className={className} width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Logo({ compact = false }: { compact?: boolean }) {
  return (
    <div className={`logo ${compact ? "logo-compact" : ""}`} aria-label="LIMPYO SLSU">
      <div className="logo-mark"><Icon name="leaf" size={compact ? 19 : 26} /><span>SLSU</span></div>
      {!compact && <div><b>LIMPYO</b><small>SOUTHERN LEYTE STATE UNIVERSITY</small></div>}
    </div>
  );
}

export default function ForgotPassword({ status }: { status?: string }) {
    const { data, setData, post, processing, errors } = useForm({
        email: '',
    });

    const submit = (e: FormEvent) => {
        e.preventDefault();
        post(route('password.email'));
    };

    return (
        <main className="login-screen" style={{ "--campus": `url(${campusImage})` } as CSSProperties}>
            <Head title="Forgot Password" />
            <div className="login-photo" />
            <div className="login-card">
                <Logo />
                <header className="login-intro">
                    <h1>Forgot password?</h1>
                    <p>Enter your university email address and we'll send you a password reset link.</p>
                </header>

                {status && (
                    <div className="status-message" role="status">
                        {status}
                    </div>
                )}

                <form onSubmit={submit} noValidate>
                    <label htmlFor="email">University email</label>
                    <div className={`field ${errors.email ? "field-error" : ""}`}>
                        <Icon name="mail" size={18} />
                        <input
                            id="email"
                            name="email"
                            type="email"
                            value={data.email}
                            placeholder="Enter your email"
                            autoComplete="email"
                            autoFocus
                            onChange={(e) => setData('email', e.target.value)}
                        />
                    </div>
                    {errors.email && <p className="error-message" role="alert">{errors.email}</p>}

                    <button className="login-button" type="submit" disabled={processing}>
                        {processing && <span className="spinner" />} {processing ? "Sending link..." : "Email Password Reset Link"}
                    </button>
                </form>

                <p className="access-note"><Icon name="shield" size={15} /> Access is limited to authorized university personnel.</p>
                <div className="text-center mt-4">
                    <Link href={route('login')} className="demo-link">Back to Log in</Link>
                </div>
            </div>
            <div className="gold-swoosh" />
        </main>
    );
}
