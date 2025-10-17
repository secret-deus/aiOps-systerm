package platformlib

import (
	"strings"
	"testing"
)

func TestServiceBanner(t *testing.T) {
	banner := ServiceBanner("test-service")
	if !strings.Contains(banner, "test-service") {
		t.Errorf("expected banner to contain service name, got: %s", banner)
	}
	if !strings.Contains(banner, version) {
		t.Errorf("expected banner to contain version, got: %s", banner)
	}
}
