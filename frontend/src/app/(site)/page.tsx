import { Suspense } from "react";
import Link from "next/link";
import { getCategories, getProducts } from "@/lib/api";
import { ProductCard } from "@/components/product-card";

export default function HomePage({ searchParams }: PageProps<"/">) {
  return (
    <>
      <section className="mx-auto max-w-[1200px] px-5 pb-12 pt-16 text-center md:px-8 md:pt-24">
        <p className="eyebrow">Sewa baju adat & acara</p>
        <h1 className="mt-4 text-[40px] md:text-[64px]">Tampil serasi di hari istimewa</h1>
        <p className="mx-auto mt-5 max-w-xl text-lg leading-relaxed text-taupe-900">
          Pilih baju bodo, jas, sarung, jilbab &amp; manset. Lihat ukuran, harga, dan tanggal yang
          masih kosong, lalu pesan langsung dari sini.
        </p>
      </section>

      <section id="katalog" className="mx-auto max-w-[1200px] px-5 pb-24 md:px-8">
        <Suspense fallback={<CatalogSkeleton />}>
          <Catalog searchParams={searchParams} />
        </Suspense>
      </section>
    </>
  );
}

async function Catalog({ searchParams }: Pick<PageProps<"/">, "searchParams">) {
  const { kategori } = await searchParams;
  const active = typeof kategori === "string" ? kategori : undefined;

  let categories, products;
  try {
    [categories, products] = await Promise.all([getCategories(), getProducts(active)]);
  } catch {
    return (
      <p className="rounded-lg bg-danger-bg p-6 text-center text-danger">
        Katalog belum bisa dimuat. Silakan coba beberapa saat lagi.
      </p>
    );
  }

  return (
    <>
      <nav aria-label="Kategori" className="mb-8 flex flex-wrap justify-center gap-2">
        <CategoryChip href="/#katalog" active={!active}>
          Semua
        </CategoryChip>
        {categories.map((c) => (
          <CategoryChip key={c.id} href={`/?kategori=${c.slug}#katalog`} active={active === c.slug}>
            {c.name}
          </CategoryChip>
        ))}
      </nav>

      {products.length === 0 ? (
        <p className="py-16 text-center text-taupe-900">Belum ada model di kategori ini.</p>
      ) : (
        <div className="grid grid-cols-2 gap-4 md:grid-cols-3 md:gap-6 lg:grid-cols-4">
          {products.map((p) => (
            <ProductCard key={p.id} product={p} />
          ))}
        </div>
      )}
    </>
  );
}

function CategoryChip({
  href,
  active,
  children,
}: {
  href: string;
  active: boolean;
  children: React.ReactNode;
}) {
  return (
    <Link
      href={href}
      aria-current={active ? "page" : undefined}
      className={`rounded-full border px-4 py-2 text-sm font-medium transition-colors duration-150 ${
        active
          ? "border-taupe-700 bg-taupe-700 text-white"
          : "border-taupe-300 hover:bg-cream-200"
      }`}
    >
      {children}
    </Link>
  );
}

function CatalogSkeleton() {
  return (
    <div className="grid grid-cols-2 gap-4 md:grid-cols-3 md:gap-6 lg:grid-cols-4" aria-busy>
      {Array.from({ length: 8 }, (_, i) => (
        <div key={i} className="flex flex-col gap-3">
          <div className="aspect-[4/5] animate-pulse rounded-lg bg-cream-200" />
          <div className="h-4 w-1/3 animate-pulse rounded bg-cream-200" />
          <div className="h-6 w-2/3 animate-pulse rounded bg-cream-200" />
        </div>
      ))}
    </div>
  );
}
