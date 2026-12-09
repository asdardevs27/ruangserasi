export const metadata = { title: "Dashboard" };

const cards = [
  { label: "Ambil hari ini", hint: "Jadwal pengambilan baju" },
  { label: "Kembali hari ini", hint: "Jadwal pengembalian baju" },
  { label: "Terlambat", hint: "Lewat tanggal kembali" },
  { label: "Order baru", hint: "Menunggu konfirmasi / bayar" },
];

// TODO (PRD §6.6): isi angka dari API dashboard.
export default function AdminDashboard() {
  return (
    <div className="mx-auto max-w-[1440px]">
      <h1 className="text-[32px]">Dashboard</h1>
      <div className="mt-6 grid grid-cols-2 gap-4 lg:grid-cols-4">
        {cards.map((c) => (
          <div key={c.label} className="rounded-lg border border-cream-300 bg-white p-5 shadow-sm">
            <p className="eyebrow">{c.label}</p>
            <p className="mt-2 font-display text-4xl font-semibold">–</p>
            <p className="mt-1 text-sm text-taupe-900">{c.hint}</p>
          </div>
        ))}
      </div>
    </div>
  );
}
