import Link from "next/link";
import type { Product } from "@/lib/api";
import { formatRupiah } from "@/lib/format";
import { StatusBadge } from "./status-badge";
import { PhotoPlaceholder } from "./photo-placeholder";

export function ProductPrice({ product }: { product: Product }) {
  if (product.price_package != null) {
    return (
      <p className="font-semibold tabular-nums text-lg">
        {formatRupiah(product.price_package)}
        <span className="text-sm font-normal text-taupe-900">
          {" "}
          / paket{product.package_days ? ` ${product.package_days} hari` : ""}
        </span>
      </p>
    );
  }
  if (product.price_daily != null) {
    return (
      <p className="font-semibold tabular-nums text-lg">
        {formatRupiah(product.price_daily)}
        <span className="text-sm font-normal text-taupe-900"> / hari</span>
      </p>
    );
  }
  return <p className="text-sm text-taupe-900">Hubungi kami untuk harga</p>;
}

export function ProductCard({ product }: { product: Product }) {
  return (
    <Link href={`/baju/${product.slug}`} className="group flex flex-col gap-3">
      <div className="relative aspect-[4/5] overflow-hidden rounded-lg bg-cream-200 shadow-sm transition-shadow duration-150 group-hover:shadow-md">
        {product.photos[0] ? (
          // eslint-disable-next-line @next/next/no-img-element -- foto dari API; ganti ke next/image setelah domain storage ditetapkan
          <img
            src={product.photos[0]}
            alt={product.name}
            className="size-full object-cover transition-transform duration-250 group-hover:scale-[1.03]"
          />
        ) : (
          <PhotoPlaceholder />
        )}
        <div className="absolute left-3 top-3">
          <StatusBadge status={product.status} />
        </div>
      </div>
      <div className="flex flex-col gap-1">
        <p className="eyebrow">{product.category.name}</p>
        <h3 className="text-[22px] font-semibold">{product.name}</h3>
        {product.sizes.length > 0 && (
          <p className="text-sm text-taupe-900">Ukuran: {product.sizes.join(", ")}</p>
        )}
        <ProductPrice product={product} />
      </div>
    </Link>
  );
}
