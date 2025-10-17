package platforminfo

import "github.com/ops-platform/ops-platform/pkg/platformlib"

const serviceName = "control-plane"

// Banner returns the banner for the control plane service.
func Banner() string {
	return platformlib.ServiceBanner(serviceName)
}
