package catalog

import "testing"

func TestDeriveStatus(t *testing.T) {
	tests := []struct {
		name                       string
		available, rented, laundry int
		want                       Status
	}{
		{"ada unit siap", 1, 2, 1, StatusAvailable},
		{"semua disewa", 0, 2, 0, StatusRented},
		{"disewa dan laundry", 0, 1, 1, StatusRented},
		{"semua laundry", 0, 0, 2, StatusLaundry},
		{"belum ada unit", 0, 0, 0, StatusUnavailable},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := deriveStatus(tt.available, tt.rented, tt.laundry); got != tt.want {
				t.Errorf("deriveStatus(%d,%d,%d) = %q, want %q", tt.available, tt.rented, tt.laundry, got, tt.want)
			}
		})
	}
}
