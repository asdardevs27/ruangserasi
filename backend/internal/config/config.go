package config

import (
	"fmt"
	"os"
	"strings"

	"github.com/joho/godotenv"
)

type Config struct {
	AppEnv         string
	HTTPAddr       string
	DatabaseDSN    string
	AllowedOrigins []string
}

// Load reads configuration from environment variables. A .env file in the
// working directory is loaded first if present (it never overrides real env vars).
func Load() (Config, error) {
	_ = godotenv.Load()

	cfg := Config{
		AppEnv:         getenv("APP_ENV", "development"),
		HTTPAddr:       getenv("HTTP_ADDR", ":8080"),
		DatabaseDSN:    os.Getenv("DATABASE_DSN"),
		AllowedOrigins: splitCSV(getenv("CORS_ALLOWED_ORIGINS", "http://localhost:3000")),
	}

	if cfg.DatabaseDSN == "" {
		return cfg, fmt.Errorf("DATABASE_DSN wajib diisi (lihat .env.example)")
	}
	return cfg, nil
}

func (c Config) IsDev() bool { return c.AppEnv == "development" }

func getenv(key, fallback string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return fallback
}

func splitCSV(s string) []string {
	var out []string
	for _, p := range strings.Split(s, ",") {
		if p = strings.TrimSpace(p); p != "" {
			out = append(out, p)
		}
	}
	return out
}
