const rupiah = new Intl.NumberFormat("id-ID", {
  style: "currency",
  currency: "IDR",
  maximumFractionDigits: 0,
});

/** 350000 → "Rp 350.000" */
export function formatRupiah(value: number): string {
  return rupiah.format(value).replace(/ /g, " ");
}
