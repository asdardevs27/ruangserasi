import Link from "next/link";

export default function NotFound() {
  return (
    <main className="mx-auto flex max-w-xl flex-1 flex-col items-center justify-center px-5 py-24 text-center">
      <p className="eyebrow">404</p>
      <h1 className="mt-3 text-[32px] md:text-[44px]">Halaman tidak ditemukan</h1>
      <p className="mt-4 text-taupe-900">Mungkin baju ini sudah tidak tersedia atau alamatnya salah.</p>
      <Link href="/" className="btn-primary mt-8">
        Lihat katalog
      </Link>
    </main>
  );
}
