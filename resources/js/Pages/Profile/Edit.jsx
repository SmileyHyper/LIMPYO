import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout';
import { Head, useForm, usePage } from '@inertiajs/react';
import { useEffect } from 'react';

export default function Edit() {
    const user = usePage().props.auth.user;
    const profile = useForm({ name: user.name, email: user.email });
    const password = useForm({ current_password: '', password: '', password_confirmation: '' });

    useEffect(() => {
        if (profile.recentlySuccessful) {
            const timeout = window.setTimeout(() => profile.clearErrors(), 3500);
            return () => window.clearTimeout(timeout);
        }
    }, [profile.recentlySuccessful]);

    function saveProfile(event) {
        event.preventDefault();
        profile.patch(route('profile.update'), { preserveScroll: true });
    }

    function savePassword(event) {
        event.preventDefault();
        password.put(route('password.update'), { preserveScroll: true, onSuccess: () => password.reset() });
    }

    return <AuthenticatedLayout selected="Settings">
        <Head title="Settings" />
        <main className="reference-module-page settings-page">
            <div className="ref-breadcrumb"><div>Admin <span>/</span> <b>Settings</b></div><time>{new Date().toLocaleDateString('en-US', { weekday: 'long', month: 'long', day: 'numeric', year: 'numeric' })}</time></div>
            <header className="ref-page-header"><div><h1>Settings</h1><p>Update your profile details and account password.</p></div></header>

            <section className="card settings-card">
                <header><div><h2>Profile information</h2><p>Change the name and university email used for your account.</p></div></header>
                <form onSubmit={saveProfile} className="settings-form">
                    <label>Name<input autoComplete="name" required maxLength={255} value={profile.data.name} onChange={(event) => profile.setData('name', event.target.value)} />{profile.errors.name && <small role="alert">{profile.errors.name}</small>}</label>
                    <label>University email<input type="email" autoComplete="email" required maxLength={255} value={profile.data.email} onChange={(event) => profile.setData('email', event.target.value)} />{profile.errors.email && <small role="alert">{profile.errors.email}</small>}</label>
                    <div className="settings-submit"><button className="activity-add-button" disabled={profile.processing}>Save profile</button>{profile.recentlySuccessful && <span role="status">Your profile was updated.</span>}</div>
                </form>
            </section>

            <section className="card settings-card">
                <header><div><h2>Change password</h2><p>Enter your current password, then choose and confirm a new one.</p></div></header>
                <form onSubmit={savePassword} className="settings-form">
                    <label>Current password<input type="password" autoComplete="current-password" required value={password.data.current_password} onChange={(event) => password.setData('current_password', event.target.value)} />{password.errors.current_password && <small role="alert">{password.errors.current_password}</small>}</label>
                    <label>New password<input type="password" autoComplete="new-password" required value={password.data.password} onChange={(event) => password.setData('password', event.target.value)} />{password.errors.password && <small role="alert">{password.errors.password}</small>}</label>
                    <label>Confirm new password<input type="password" autoComplete="new-password" required value={password.data.password_confirmation} onChange={(event) => password.setData('password_confirmation', event.target.value)} />{password.errors.password_confirmation && <small role="alert">{password.errors.password_confirmation}</small>}</label>
                    <div className="settings-submit"><button className="activity-add-button" disabled={password.processing}>Update password</button>{password.recentlySuccessful && <span role="status">Your password was updated.</span>}</div>
                </form>
            </section>
        </main>
    </AuthenticatedLayout>;
}
