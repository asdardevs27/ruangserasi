import Link from "next/link";

export function SiteHeader() {
  return (
    <header className="border-b border-cream-300 bg-cream-100/90 backdrop-blur">
      <div className="mx-auto flex h-16 max-w-[1200px] items-center justify-between px-5 md:px-8">
        {/* TODO: ganti dengan file logo resmi (SVG) begitu diterima dari klien — design.md §2 */}
        <Link href="/" className="flex flex-col leading-none text-taupe-500">
          <span className="font-display text-base">Ruang</span>
          <span className="font-display text-2xl font-semibold tracking-[0.08em]">SERASI</span>
        </Link>
        <nav className="flex items-center gap-6 text-sm font-medium">
          <Link href="/" className="hover:text-taupe-700">
            Katalog
          </Link>
          <Link href="/status" className="hover:text-taupe-700">
            Cek Status
          </Link>
        </nav>
      </div>
    </header>
  );
}

export function SiteFooter() {
  return (
    <footer className="mt-auto border-t border-cream-300 py-10 text-center text-sm text-taupe-900">
      © {2026} Ruang Serasi · Sewa baju bodo, jas, sarung, jilbab &amp; manset
    </footer>
  );
}
