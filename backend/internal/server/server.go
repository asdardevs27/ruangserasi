// Package server wires routes and middleware into an http.Handler.
package server

import (
	"context"
	"database/sql"
	"net/http"
	"time"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"

	"github.com/maccatechno/ruangserasi/backend/internal/catalog"
	"github.com/maccatechno/ruangserasi/backend/internal/config"
	"github.com/maccatechno/ruangserasi/backend/internal/httpx"
)

func New(cfg config.Config, db *sql.DB) http.Handler {
	r := chi.NewRouter()
	r.Use(middleware.RequestID)
	r.Use(middleware.RealIP)
	r.Use(middleware.Logger)
	r.Use(middleware.Recoverer)
	r.Use(middleware.Timeout(30 * time.Second))
	r.Use(httpx.CORS(cfg.AllowedOrigins))

	r.Get("/healthz", func(w http.ResponseWriter, r *http.Request) {
		ctx, cancel := context.WithTimeout(r.Context(), 2*time.Second)
		defer cancel()
		if err := db.PingContext(ctx); err != nil {
			httpx.JSON(w, http.StatusServiceUnavailable, httpx.Envelope{"status": "error", "database": "down"})
			return
		}
		httpx.JSON(w, http.StatusOK, httpx.Envelope{"status": "ok", "database": "up"})
	})

	r.Route("/api/v1", func(api chi.Router) {
		catalog.NewHandler(catalog.NewRepository(db)).Routes(api)
		// Modul berikutnya (PRD §6): order, payment, handover, expense, report, settings, admin auth.
	})

	return r
}
