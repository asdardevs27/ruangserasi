# Ruang Serasi — perintah development. Jalankan dari root project.
.PHONY: help install dev-api dev-web migrate migrate-status migrate-down seed build test lint

help: ## Tampilkan daftar perintah
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

install: ## Pasang dependensi backend & frontend
	cd backend && go mod download
	cd frontend && npm install

dev-api: ## Jalankan API Go di :8080 (otomatis migrate up)
	cd backend && go run ./cmd/api

dev-web: ## Jalankan Next.js di :3000
	cd frontend && npm run dev

migrate: ## Terapkan migrasi database
	cd backend && go run ./cmd/api migrate up

migrate-status: ## Lihat status migrasi
	cd backend && go run ./cmd/api migrate status

migrate-down: ## Batalkan satu migrasi terakhir
	cd backend && go run ./cmd/api migrate down

seed: ## Isi data contoh (development saja)
	cd backend && go run ./cmd/api seed

build: ## Build binary API & frontend production
	cd backend && go build -o bin/api ./cmd/api
	cd frontend && npm run build

test: ## Jalankan test backend
	cd backend && go test ./...

lint: ## go vet + eslint + typecheck
	cd backend && go vet ./...
	cd frontend && npm run lint && npx tsc --noEmit
