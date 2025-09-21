.PHONY: build flash clean


# Serial port for UART output viewing (change to match your system)
SERIAL_PORT ?= /dev/tty.usbmodem14203


build:
	swift build --configuration release --triple armv7em-none-none-eabi --toolset toolset.json
	./elf2hex.py .build/release/STM32BlinkLED .build/release/STM32BlinkLED.hex


flash: build
	st-flash --connect-under-reset --format ihex write .build/release/STM32BlinkLED.hex


monitor:
	minicom -D $(SERIAL_PORT) -b 115200


clean:
	swift package clean
	rm -f .build/release/STM32BlinkLED.hex
