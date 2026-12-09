// Package catalog serves the public catalogue: categories and visible products.
package catalog

import (
	"context"
	"database/sql"
	"errors"
	"strings"
)

var ErrNotFound = errors.New("tidak ditemukan")

type Category struct {
	ID   uint64 `json:"id"`
	Name string `json:"name"`
	Slug string `json:"slug"`
}

// Status is the product-level availability shown in the catalogue (design.md §3.2).
type Status string

const (
	StatusAvailable   Status = "available"   // Tersedia: minimal satu unit siap
	StatusRented      Status = "rented"      // Disewa
	StatusLaundry     Status = "laundry"     // Laundry
	StatusUnavailable Status = "unavailable" // belum ada unit aktif
)

type Product struct {
	ID           uint64   `json:"id"`
	Slug         string   `json:"slug"`
	Name         string   `json:"name"`
	Description  string   `json:"description,omitempty"`
	Category     Category `json:"category"`
	PricePackage *uint64  `json:"price_package"`
	PackageDays  *uint16  `json:"package_days"`
	PriceDaily   *uint64  `json:"price_daily"`
	Sizes        []string `json:"sizes"`
	Status       Status   `json:"status"`
	Photos       []string `json:"photos"`
}

type Repository struct{ db *sql.DB }

func NewRepository(db *sql.DB) *Repository { return &Repository{db: db} }

func (r *Repository) Categories(ctx context.Context) ([]Category, error) {
	rows, err := r.db.QueryContext(ctx,
		`SELECT id, name, slug FROM categories ORDER BY sort_order, name`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	out := []Category{}
	for rows.Next() {
		var c Category
		if err := rows.Scan(&c.ID, &c.Name, &c.Slug); err != nil {
			return nil, err
		}
		out = append(out, c)
	}
	return out, rows.Err()
}

const productSelect = `
SELECT p.id, p.slug, p.name, COALESCE(p.description, ''),
       c.id, c.name, c.slug,
       p.price_package, p.package_days, p.price_daily,
       COALESCE((SELECT GROUP_CONCAT(DISTINCT u.size ORDER BY FIELD(u.size,'S','M','L','XL'), u.size SEPARATOR ',')
                 FROM units u WHERE u.product_id = p.id AND u.status <> 'inactive'), ''),
       (SELECT COUNT(*) FROM units u WHERE u.product_id = p.id AND u.status = 'available'),
       (SELECT COUNT(*) FROM units u WHERE u.product_id = p.id AND u.status = 'rented'),
       (SELECT COUNT(*) FROM units u WHERE u.product_id = p.id AND u.status = 'laundry'),
       COALESCE((SELECT GROUP_CONCAT(ph.path ORDER BY ph.sort_order, ph.id SEPARATOR '\n')
                 FROM product_photos ph WHERE ph.product_id = p.id), '')
FROM products p
JOIN categories c ON c.id = p.category_id
WHERE p.is_visible = TRUE`

// Products lists visible products, optionally filtered by category slug.
func (r *Repository) Products(ctx context.Context, categorySlug string) ([]Product, error) {
	q := productSelect
	var args []any
	if categorySlug != "" {
		q += ` AND c.slug = ?`
		args = append(args, categorySlug)
	}
	q += ` ORDER BY c.sort_order, p.name`

	rows, err := r.db.QueryContext(ctx, q, args...)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	out := []Product{}
	for rows.Next() {
		p, err := scanProduct(rows)
		if err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

func (r *Repository) ProductBySlug(ctx context.Context, slug string) (Product, error) {
	row := r.db.QueryRowContext(ctx, productSelect+` AND p.slug = ?`, slug)
	p, err := scanProduct(row)
	if errors.Is(err, sql.ErrNoRows) {
		return Product{}, ErrNotFound
	}
	return p, err
}

type scanner interface{ Scan(dest ...any) error }

func scanProduct(s scanner) (Product, error) {
	var (
		p                          Product
		sizes, photos              string
		available, rented, laundry int
	)
	err := s.Scan(&p.ID, &p.Slug, &p.Name, &p.Description,
		&p.Category.ID, &p.Category.Name, &p.Category.Slug,
		&p.PricePackage, &p.PackageDays, &p.PriceDaily,
		&sizes, &available, &rented, &laundry, &photos)
	if err != nil {
		return p, err
	}
	p.Sizes = splitNonEmpty(sizes, ",")
	p.Photos = splitNonEmpty(photos, "\n")
	p.Status = deriveStatus(available, rented, laundry)
	return p, nil
}

func deriveStatus(available, rented, laundry int) Status {
	switch {
	case available > 0:
		return StatusAvailable
	case rented > 0:
		return StatusRented
	case laundry > 0:
		return StatusLaundry
	default:
		return StatusUnavailable
	}
}

func splitNonEmpty(s, sep string) []string {
	out := []string{}
	for _, v := range strings.Split(s, sep) {
		if v != "" {
			out = append(out, v)
		}
	}
	return out
}
