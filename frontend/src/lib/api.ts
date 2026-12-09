import "server-only";

// Dipanggil dari Server Components. Browser tidak memanggil API ini langsung.
const API_URL = process.env.API_URL ?? "http://localhost:8080";

export type Category = { id: number; name: string; slug: string };

export type ProductStatus = "available" | "rented" | "laundry" | "unavailable";

export type Product = {
  id: number;
  slug: string;
  name: string;
  description?: string;
  category: Category;
  price_package: number | null;
  package_days: number | null;
  price_daily: number | null;
  sizes: string[];
  status: ProductStatus;
  photos: string[];
};

export class ApiError extends Error {
  constructor(
    public status: number,
    message: string,
  ) {
    super(message);
  }
}

async function get<T>(path: string): Promise<T> {
  const res = await fetch(`${API_URL}${path}`, {
    headers: { Accept: "application/json" },
  });
  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new ApiError(res.status, body.error ?? res.statusText);
  }
  const body = (await res.json()) as { data: T };
  return body.data;
}

export function getCategories() {
  return get<Category[]>("/api/v1/categories");
}

export function getProducts(category?: string) {
  const qs = category ? `?category=${encodeURIComponent(category)}` : "";
  return get<Product[]>(`/api/v1/products${qs}`);
}

export function getProduct(slug: string) {
  return get<Product>(`/api/v1/products/${encodeURIComponent(slug)}`);
}
