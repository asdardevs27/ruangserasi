// Package migrations embeds the SQL migration files so the API binary can
// migrate the database without shipping the files separately.
package migrations

import "embed"

//go:embed *.sql
var FS embed.FS
