import type { Metadata } from "next";
import Link from "next/link";
import { AdminNav } from "./admin-nav";

export const metadata: Metadata = {
  title: { default: "Admin", template: "%s · Admin Ruang Serasi" },
  robots: { index: false },
};

// TODO (PRD §3): lindungi seluruh /admin dengan login admin.
export default function AdminLayout({ children }: LayoutProps<"/admin">) {
  return (
    <div className="flex min-h-full flex-1 flex-col md:flex-row">
      <aside className="border-b border-cream-300 bg-cream-50 p-4 md:w-60 md:border-b-0 md:border-r">
        <Link href="/admin" className="mb-4 block px-3 leading-none text-taupe-500">
          <span className="font-display text-sm">Ruang</span>{" "}
          <span className="font-display text-xl font-semibold tracking-[0.08em]">SERASI</span>
          <span className="eyebrow mt-1 block text-[11px]">Panel admin</span>
        </Link>
        <AdminNav />
      </aside>
      <main className="flex-1 bg-cream-50 p-5 md:p-8">{children}</main>
    </div>
  );
}
