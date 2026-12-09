/** Placeholder untuk halaman yang belum dibangun. Hapus begitu halaman diisi. */
export function ComingSoon({ title, prd }: { title: string; prd: string }) {
  return (
    <div className="mx-auto max-w-xl px-5 py-24 text-center">
      <p className="eyebrow">Segera hadir</p>
      <h1 className="mt-3 text-[32px] md:text-[44px]">{title}</h1>
      <p className="mt-4 text-taupe-900">Halaman ini sedang disiapkan ({prd}).</p>
    </div>
  );
}
