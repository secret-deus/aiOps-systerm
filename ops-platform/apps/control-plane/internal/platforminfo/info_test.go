package platforminfo

import "testing"

func TestBanner(t *testing.T) {
	banner := Banner()
	if banner == "" {
		t.Fatal("expected banner to be non-empty")
	}
}
