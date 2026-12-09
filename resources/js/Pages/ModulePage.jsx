import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout';
import { Head, Link } from '@inertiajs/react';

export default function ModulePage({ auth, title, selected, description }) {
    return (
        <AuthenticatedLayout user={auth.user} selected={selected}>
            <Head title={title} />
            <div className="py-12 px-6">
                <div className="module-heading flex justify-between items-center mb-6">
                    <div className="page-title">
                        <small className="text-gold-dark font-bold uppercase tracking-widest text-xs">LIMPYO SLSU MODULE</small>
                        <h2 className="text-2xl font-bold text-navy">{title}</h2>
                    </div>
                </div>
                <section className="card bg-white rounded-xl shadow-sm border border-gray-100 p-8">
                    <p className="text-gray-600 leading-relaxed">{description}</p>
                    <p className="text-gray-500 text-sm mt-3">This section is ready to use as the starting point for the {title} module.</p>
                    <Link href={route('dashboard')} className="inline-flex mt-6 px-4 py-2 rounded-lg bg-navy text-white font-bold text-sm hover:bg-blue-900">
                        Back to dashboard
                    </Link>
                </section>
            </div>
        </AuthenticatedLayout>
    );
}
