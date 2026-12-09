import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ApiError, getProduct } from "@/lib/api";
import { StatusBadge } from "@/components/status-badge";
import { ProductPrice } from "@/components/product-card";
import { PhotoPlaceholder } from "@/components/photo-placeholder";

export default function ProductPage({ params }: PageProps<"/baju/[slug]">) {
  return (
    <div className="mx-auto max-w-[1200px] px-5 py-10 md:px-8 md:py-16">
      <Link href="/#katalog" className="text-sm font-medium text-taupe-700 hover:underline">
        ← Kembali ke katalog
      </Link>
      <Suspense fallback={<div className="mt-6 aspect-[4/5] max-w-md animate-pulse rounded-lg bg-cream-200" />}>
        <ProductDetail params={params} />
      </Suspense>
    </div>
  );
}

async function ProductDetail({ params }: Pick<PageProps<"/baju/[slug]">, "params">) {
  const { slug } = await params;

  let product;
  try {
    product = await getProduct(slug);
  } catch (err) {
    if (err instanceof ApiError && err.status === 404) notFound();
    throw err;
  }

  return (
    <div className="mt-6 grid gap-8 md:grid-cols-2 md:gap-12">
      <div className="grid gap-3">
        <div className="aspect-[4/5] overflow-hidden rounded-lg">
          {product.photos[0] ? (
            // eslint-disable-next-line @next/next/no-img-element -- lihat product-card.tsx
            <img src={product.photos[0]} alt={product.name} className="size-full object-cover" />
          ) : (
            <PhotoPlaceholder />
          )}
        </div>
      </div>

      <div className="flex flex-col gap-4">
        <p className="eyebrow">{product.category.name}</p>
        <h1 className="text-[32px] md:text-[44px]">{product.name}</h1>
        <div>
          <StatusBadge status={product.status} />
        </div>
        <ProductPrice product={product} />
        {product.description && (
          <p className="leading-relaxed text-taupe-900">{product.description}</p>
        )}
        {product.sizes.length > 0 && (
          <div>
            <p className="mb-2 text-sm font-medium">Ukuran</p>
            <ul className="flex flex-wrap gap-2">
              {product.sizes.map((s) => (
                <li key={s} className="rounded-sm border border-taupe-300 px-3 py-1 text-sm">
                  {s}
                </li>
              ))}
            </ul>
          </div>
        )}
        {/* TODO (PRD KAT-3): kalender tanggal yang masih kosong */}
        <Link href={`/order?baju=${product.slug}`} className="btn-primary mt-4 self-start">
          Pesan sekarang
        </Link>
      </div>
    </div>
  );
}
