import Registers


@main
struct STM32BlinkLED {
    static func main() {
        // Initialize UART for output
        initUartOutput()

        // Enable clock for GPIO port I
        rcc.ahb1enr.modify {
                   $0.raw.gpiocen = 1
                   $0.raw.gpioaen = 1
               }



        // Configure I1 as output
        gpioc.moder.modify { $0.raw.moder13 = 0b01 } // Output mode
        gpioc.otyper.modify { $0.raw.ot13 = 0b0 }    // Push-pull mode
        gpioc.ospeedr.modify { $0.raw.ospeedr13 = 0b00 } // Low speed


        print("Hello from Embedded Swift on STM32F7!")


        // Main loop - toggle LED and print message
        var count = 0
        while true {
            // Toggle the LED
            let ledState = count % 2 == 0
            gpioc.bsrr.write {
                if ledState {
                    $0.raw.bs1 = 1  // Set pin (LED on)
                } else {
                    $0.raw.br1 = 1  // Reset pin (LED off)
                }
            }


            // Print status message every iteration
            print("LED is now \(ledState ? "ON" : "OFF") - count: \(count)")


            // Delay using a simple counter
            for _ in 0..<500_000 {
                // Empty loop to create delay
                // This is not accurate timing, just a busy-wait
            }


            count += 1
        }
    }
}
