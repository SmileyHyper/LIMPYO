import { useState } from 'react';
import campusImage from '../../assets/slsu-campus.png';
import { Head, Link, useForm } from '@inertiajs/react';

function AuthIcon({ name, size = 18 }) {
    const paths = {
        leaf: <><path d="M20 4C11 4 5 8 5 15c0 3 2 5 5 5 7 0 10-8 10-16Z" /><path d="M4 21c3-6 7-9 12-12" /></>,
        user: <><circle cx="12" cy="8" r="4" /><path d="M4 21a8 8 0 0 1 16 0" /></>,
        mail: <><rect x="3" y="5" width="18" height="14" rx="2" /><path d="m3 7 9 6 9-6" /></>,
        lock: <><rect x="4" y="10" width="16" height="11" rx="2" /><path d="M8 10V7a4 4 0 0 1 8 0v3" /></>,
        eye: <><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z" /><circle cx="12" cy="12" r="2.5" /></>,
        eyeOff: <><path d="m3 3 18 18M10.5 6.2A11 11 0 0 1 12 6c6.5 0 10 6 10 6a16 16 0 0 1-2.1 2.8M6.3 6.3C3.5 8.1 2 12 2 12s3.5 6 10 6c1.5 0 2.8-.3 4-.8" /></>,
        check: <path d="m5 12 4 4L19 6" />,
    };

    return <svg aria-hidden="true" width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">{paths[name]}</svg>;
}

function Brand() {
    return (
        <div className="register-brand">
            <div className="register-brand-mark"><AuthIcon name="leaf" size={25} /><span>SLSU</span></div>
            <div><b>LIMPYO</b><small>SOUTHERN LEYTE STATE UNIVERSITY</small></div>
        </div>
    );
}

export default function Register() {
    const [showPassword, setShowPassword] = useState(false);
    const [showConfirmation, setShowConfirmation] = useState(false);
    const { data, setData, post, processing, errors, reset } = useForm({
        name: '',
        email: '',
        password: '',
        password_confirmation: '',
    });

    const submit = (event) => {
        event.preventDefault();
        post(route('register'), {
            onFinish: () => reset('password', 'password_confirmation'),
        });
    };

    return (
        <main className="register-screen" style={{ '--campus': `url(${campusImage})` }}>
            <Head title="Create account" />
            <div className="register-shell">
                <Brand />
                <section className="register-card" aria-labelledby="register-title">
                    <div className="register-heading">
                        <span className="register-kicker"><AuthIcon name="leaf" size={14} /> SUSTAINABLE CAMPUS</span>
                        <h1 id="register-title">Create your account</h1>
                        <p>Join LIMPYO SLSU to support a cleaner, more sustainable university.</p>
                    </div>

                    <form onSubmit={submit}>
                        <div className="register-field-group">
                            <label htmlFor="name">Full name</label>
                            <div className={`register-input ${errors.name ? 'has-error' : ''}`}>
                                <AuthIcon name="user" />
                                <input id="name" name="name" type="text" value={data.name} placeholder="Enter your full name" autoComplete="name" autoFocus required aria-invalid={Boolean(errors.name)} onChange={(event) => setData('name', event.target.value)} />
                            </div>
                            {errors.name && <p className="register-error" role="alert">{errors.name}</p>}
                        </div>

                        <div className="register-field-group">
                            <label htmlFor="email">University email</label>
                            <div className={`register-input ${errors.email ? 'has-error' : ''}`}>
                                <AuthIcon name="mail" />
                                <input id="email" name="email" type="email" value={data.email} placeholder="name@southernleytestateu.edu.ph" autoComplete="email" required aria-invalid={Boolean(errors.email)} onChange={(event) => setData('email', event.target.value)} />
                            </div>
                            {errors.email && <p className="register-error" role="alert">{errors.email}</p>}
                        </div>

                        <div className="register-field-group">
                            <label htmlFor="password">Password</label>
                            <div className={`register-input ${errors.password ? 'has-error' : ''}`}>
                                <AuthIcon name="lock" />
                                <input id="password" name="password" type={showPassword ? 'text' : 'password'} value={data.password} placeholder="Create a password" autoComplete="new-password" required aria-invalid={Boolean(errors.password)} onChange={(event) => setData('password', event.target.value)} />
                                <button type="button" className="register-password-toggle" aria-label={showPassword ? 'Hide password' : 'Show password'} onClick={() => setShowPassword((visible) => !visible)}><AuthIcon name={showPassword ? 'eyeOff' : 'eye'} size={17} /></button>
                            </div>
                            {errors.password ? <p className="register-error" role="alert">{errors.password}</p> : <p className="register-hint">Choose a password you do not use elsewhere.</p>}
                        </div>

                        <div className="register-field-group">
                            <label htmlFor="password_confirmation">Confirm password</label>
                            <div className={`register-input ${errors.password_confirmation ? 'has-error' : ''}`}>
                                <AuthIcon name="lock" />
                                <input id="password_confirmation" name="password_confirmation" type={showConfirmation ? 'text' : 'password'} value={data.password_confirmation} placeholder="Enter your password again" autoComplete="new-password" required aria-invalid={Boolean(errors.password_confirmation)} onChange={(event) => setData('password_confirmation', event.target.value)} />
                                <button type="button" className="register-password-toggle" aria-label={showConfirmation ? 'Hide confirmation' : 'Show confirmation'} onClick={() => setShowConfirmation((visible) => !visible)}><AuthIcon name={showConfirmation ? 'eyeOff' : 'eye'} size={17} /></button>
                            </div>
                            {errors.password_confirmation && <p className="register-error" role="alert">{errors.password_confirmation}</p>}
                        </div>

                        <button className="register-submit" type="submit" disabled={processing}>
                            {processing ? <><span className="register-spinner" /> Creating account…</> : <>Create account <span aria-hidden="true">→</span></>}
                        </button>
                    </form>

                    <div className="register-divider"><span>Already have an account?</span></div>
                    <Link href={route('login')} className="register-login-link">Sign in</Link>
                    <p className="register-security"><AuthIcon name="check" size={15} /> For authorized university personnel</p>
                </section>
                <p className="register-footer">LIMPYO SLSU <span>·</span> Digital Monitoring and Impact Assessment</p>
            </div>
        </main>
    );
}