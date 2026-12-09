import type { ProductStatus } from "@/lib/api";

const styles: Record<ProductStatus, { label: string; className: string }> = {
  available: { label: "Tersedia", className: "bg-success-bg text-success" },
  rented: { label: "Disewa", className: "bg-info-bg text-info" },
  laundry: { label: "Laundry", className: "bg-warning-bg text-warning" },
  unavailable: { label: "Belum tersedia", className: "bg-cream-200 text-taupe-900" },
};

export function StatusBadge({ status }: { status: ProductStatus }) {
  const s = styles[status];
  return (
    <span
      className={`inline-flex items-center gap-1.5 rounded-sm px-2 py-0.5 text-[13px] font-semibold ${s.className}`}
    >
      <span aria-hidden className="size-1.5 rounded-full bg-current" />
      {s.label}
    </span>
  );
}
