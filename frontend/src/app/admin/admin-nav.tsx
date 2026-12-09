"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

const items = [
  { href: "/admin", label: "Dashboard" },
  { href: "/admin/order", label: "Order & jadwal" },
  { href: "/admin/serah-terima", label: "Serah terima" },
  { href: "/admin/katalog", label: "Kelola katalog" },
  { href: "/admin/pengeluaran", label: "Pengeluaran & stok" },
  { href: "/admin/rekap", label: "Rekap bulanan" },
  { href: "/admin/pengaturan", label: "Pengaturan WA" },
];

export function AdminNav() {
  const pathname = usePathname();
  return (
    <nav className="flex gap-1 overflow-x-auto md:flex-col">
      {items.map((item) => {
        const active =
          item.href === "/admin" ? pathname === "/admin" : pathname.startsWith(item.href);
        return (
          <Link
            key={item.href}
            href={item.href}
            aria-current={active ? "page" : undefined}
            className={`whitespace-nowrap rounded-md border-l-[3px] px-3 py-2 text-sm font-medium transition-colors duration-150 ${
              active
                ? "border-taupe-700 bg-cream-200 text-ink"
                : "border-transparent text-taupe-900 hover:bg-cream-200"
            }`}
          >
            {item.label}
          </Link>
        );
      })}
    </nav>
  );
}
