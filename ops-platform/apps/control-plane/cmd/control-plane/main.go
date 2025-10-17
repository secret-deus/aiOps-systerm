package main

import (
	"fmt"

	"github.com/ops-platform/ops-platform/apps/control-plane/internal/platforminfo"
)

func main() {
	fmt.Println(platforminfo.Banner())
	fmt.Println("Starting control plane...")
}
