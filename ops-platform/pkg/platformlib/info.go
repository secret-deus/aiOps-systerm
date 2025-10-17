package platformlib

import "fmt"

const version = "0.1.0"

// ServiceBanner returns a standardized banner message for services.
func ServiceBanner(service string) string {
	return fmt.Sprintf("%s service (v%s)", service, version)
}
