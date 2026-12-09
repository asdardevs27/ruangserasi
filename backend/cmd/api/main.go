// Command api runs the Ruang Serasi HTTP API.
//
//	go run ./cmd/api            # migrate up, then serve
//	go run ./cmd/api migrate up|down|status|reset
//	go run ./cmd/api seed [file]  # default seeds/dev.sql, development only
package main

import (
	"context"
	"errors"
	"log/slog"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/maccatechno/ruangserasi/backend/internal/config"
	"github.com/maccatechno/ruangserasi/backend/internal/database"
	"github.com/maccatechno/ruangserasi/backend/internal/server"
)

func main() {
	if err := run(); err != nil {
		slog.Error("fatal", "err", err)
		os.Exit(1)
	}
}

func run() error {
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()

	cfg, err := config.Load()
	if err != nil {
		return err
	}

	db, err := database.Open(ctx, cfg.DatabaseDSN)
	if err != nil {
		return err
	}
	defer db.Close()

	if len(os.Args) > 1 && os.Args[1] == "migrate" {
		cmd := "up"
		if len(os.Args) > 2 {
			cmd = os.Args[2]
		}
		return database.Migrate(ctx, db, cmd)
	}

	if err := database.Migrate(ctx, db, "up"); err != nil {
		return err
	}

	if len(os.Args) > 1 && os.Args[1] == "seed" {
		if !cfg.IsDev() {
			return errors.New("seed hanya boleh dijalankan saat APP_ENV=development")
		}
		file := "seeds/dev.sql"
		if len(os.Args) > 2 {
			file = os.Args[2]
		}
		if err := database.ExecFile(ctx, cfg.DatabaseDSN, file); err != nil {
			return err
		}
		slog.Info("seed selesai", "file", file)
		return nil
	}

	srv := &http.Server{
		Addr:              cfg.HTTPAddr,
		Handler:           server.New(cfg, db),
		ReadHeaderTimeout: 10 * time.Second,
	}

	errCh := make(chan error, 1)
	go func() {
		slog.Info("API berjalan", "addr", cfg.HTTPAddr, "env", cfg.AppEnv)
		if err := srv.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
			errCh <- err
		}
	}()

	select {
	case err := <-errCh:
		return err
	case <-ctx.Done():
	}

	slog.Info("mematikan server…")
	shutdownCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	return srv.Shutdown(shutdownCtx)
}
