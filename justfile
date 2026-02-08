attach-probe:
	./scripts/attach-probe.sh

run-pico1:
	just attach-probe
	cargo run-pico1

run-pico2:
	just attach-probe
	cargo run-pico2

check-pico1:
	cargo check-pico1

check-pico2:
	cargo check-pico2

build-pico1:
	cargo build-pico1

build-pico2:
	cargo build-pico2

flash-usb-pico1:
	cargo build-pico1
	picotool load -fx target/thumbv6m-none-eabi/release/device-envoy-blinky

flash-usb-pico2:
	cargo build-pico2
	picotool load -fx target/thumbv8m.main-none-eabihf/release/device-envoy-blinky
