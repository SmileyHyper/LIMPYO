import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout';
import { Head, Link } from '@inertiajs/react';

const itemCategories = [
    ['Plastic food containers', 20000], ['Styrofoam food containers', 8000], ['Disposable plates and bowls', 15000],
    ['Plastic spoons, forks and knives', 18000], ['Plastic cups and drinking glasses', 12000], ['Plastic straws', 6000],
    ['Disposable beverage bottles', 5000], ['Other disposable food service items', 1000],
];

function PageTop({ title, description, onExport }) {
    return <>
        <div className="ref-breadcrumb"><div>Monitoring <span>/</span> <b>{title}</b></div><time>{new Date().toLocaleDateString('en-US', { weekday: 'long', month: 'long', day: 'numeric', year: 'numeric' })}</time></div>
        <header className="ref-page-header"><div><h1>{title}</h1><p>{description}</p></div><button type="button" className="ref-export" onClick={onExport}><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 4v11M7 11l5 5 5-5M5 20h14"/></svg>Export</button></header>
    </>;
}

function downloadCsv(fileName, rows) {
    const csv = rows.map(row => row.map(value => `"${String(value).replaceAll('"', '""')}"`).join(',')).join('\n');
    const url = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }));
    const link = document.createElement('a'); link.href = url; link.download = fileName; link.click(); URL.revokeObjectURL(url);
}

export default function ModulePage({ auth, title, selected, description, measurements = [] }) {
    const tracking = selected === 'Single-Use Item Tracking';
    const impact = selected === 'Environmental Impact';
    const rows = tracking ? itemCategories : [];
    const totalItems = measurements.reduce((total, row) => total + Number(row.item_count || 0), 0);
    const totalWeightGrams = measurements.reduce((total, row) => total + Number(row.weight_grams || 0), 0);
    const totalWeightKg = (totalWeightGrams / 1000).toLocaleString(undefined, { maximumFractionDigits: 2 });
    const uniqueActivities = new Set(measurements.map(row => row.activity_id)).size;
    const reportingCampuses = new Set(measurements.map(row => row.campus)).size;
    const impactCategories = Object.values(measurements.reduce((totals, row) => {
        totals[row.item_name] ??= { name: row.item_name, weight: 0, items: 0 };
        totals[row.item_name].weight += Number(row.weight_grams || 0);
        totals[row.item_name].items += Number(row.item_count || 0);
        return totals;
    }, {})).sort((a, b) => b.weight - a.weight);
    const monthlyWeights = Object.entries(measurements.reduce((totals, row) => {
        const month = String(row.measured_on).slice(0, 7);
        totals[month] = (totals[month] || 0) + Number(row.weight_grams || 0);
        return totals;
    }, {})).sort(([first], [second]) => first.localeCompare(second));
    const maxMonthWeight = Math.max(1, ...monthlyWeights.map(([, weight]) => weight));
    return (
        <AuthenticatedLayout user={auth.user} selected={selected}>
            <Head title={title} />
            <main className="reference-module-page">
                <PageTop title={title} description={tracking ? 'Log and monitor single-use food service items avoided across campuses.' : impact ? 'Estimated plastic waste prevented through completed activities.' : description} onExport={() => downloadCsv(`${tracking ? 'single-use-items' : 'environmental-impact'}.csv`, tracking ? [['Category', 'Items avoided'], ...rows] : [['Measure', 'Estimated items', 'Estimated weight (kg)'], ['All plastic types', totalItems, totalWeightKg], ...impactCategories.map(row => [row.name, row.items, (row.weight / 1000).toFixed(3)])])}/>
                {tracking && <>
                    <section className="ref-summary-grid" aria-label="Summary">
                        <article className="ref-summary-primary"><span>Total items avoided</span><strong>85,000</strong></article>
                        <article><span>Categories tracked</span><strong>8</strong></article>
                        <article><span>Top category</span><strong className="ref-summary-text">Plastic food containers</strong><small>20,000 items · 23.5% of total</small></article>
                    </section>
                    <section className="ref-content-grid">
                        <article className="card ref-data-card"><header><div><h2>Items avoided by category</h2><p>University-wide totals across all campuses</p></div><span className="ref-period">All time</span></header><div className="ref-category-list">{rows.map(([name, count]) => <div key={name}><span className="ref-category-icon">↻</span><div className="ref-category-info"><div><b>{name}</b><strong>{count.toLocaleString()}</strong></div><i><span style={{ width: `${count / 200}%` }}/></i></div></div>)}</div></article>
                        <aside className="ref-side-stack"><article className="card ref-side-card"><h2>By the numbers</h2><div className="ref-small-stat"><span>Items avoided this month</span><b>8,420</b></div><div className="ref-small-stat"><span>Participating campuses</span><b>6</b></div><div className="ref-small-stat"><span>Most active campus</span><b>Main Campus</b></div></article><article className="ref-side-card ref-green-note"><span>♻</span><div><b>Small choices add up</b><p>Every reusable alternative helps reduce single-use waste across SLSU.</p></div></article></aside>
                    </section>
                </>}
                {impact && <>
                    <section className="impact-feature-grid"><article className="impact-total-card"><small>ESTIMATED PLASTIC WASTE</small><strong>{totalWeightKg} kg</strong><p>Calculated from plastic types and quantities recorded for completed activities.</p></article><article className="card impact-reduction-card"><div className="impact-ring"><b>{totalItems.toLocaleString()}</b></div><div><small>ESTIMATED PLASTIC ITEMS</small><h2>Recorded per activity</h2><p>{uniqueActivities.toLocaleString()} completed activities contribute to this total.</p></div></article></section>
                    <section className="ref-content-grid impact-detail-grid"><article className="card ref-data-card"><header><div><h2>Estimated waste by month</h2><p>Plastic weight from completed activities</p></div><span className="ref-period">All dates</span></header>{measurements.length ? <div className="impact-month-chart">{monthlyWeights.map(([month, value]) => { const date = new Date(`${month}-01T00:00:00`); return <div key={month} title={`${date.toLocaleString('en-US', { month: 'long', year: 'numeric' })}: ${(value / 1000).toFixed(2)} kg`}><i style={{ height: `${Math.max(value ? 6 : 0, value / maxMonthWeight * 100)}%` }}/><small>{date.toLocaleString('en-US', { month: 'short', year: '2-digit' })}</small></div>; })}</div> : <div className="reports-empty"><strong>No completed activity estimates yet</strong><p>Plastic estimates will appear after an activity is completed with plastic types selected.</p></div>}</article><article className="card ref-side-card impact-facts"><h2>Impact at a glance</h2><div className="ref-small-stat"><span>Estimated plastic items</span><b>{totalItems.toLocaleString()}</b></div><div className="ref-small-stat"><span>Estimated waste prevented</span><b>{totalWeightKg} kg</b></div><div className="ref-small-stat"><span>Campuses reporting</span><b>{reportingCampuses} of 6</b></div></article></section>
                    {!!impactCategories.length && <section className="card ref-data-card"><header><div><h2>Estimated plastic by type</h2><p>Roll-up of the types recorded in completed activities</p></div></header><div className="tracking-table-scroll"><table className="tracking-table"><thead><tr><th>Plastic type</th><th>Estimated items</th><th>Estimated weight</th></tr></thead><tbody>{impactCategories.map(row => <tr key={row.name}><td><strong>{row.name}</strong></td><td>{row.items.toLocaleString()}</td><td><strong>{(row.weight / 1000).toLocaleString(undefined, { maximumFractionDigits: 3 })} kg</strong></td></tr>)}</tbody></table></div></section>}
                </>}
                {!tracking && !impact && <section className="card ref-data-card"><p>{description}</p><Link href={route('dashboard')} className="ref-back-link">Back to dashboard</Link></section>}
            </main>
        </AuthenticatedLayout>
    );
}
