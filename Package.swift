// swift-tools-version: 6.0
import PackageDescription


let package = Package(
  name: "STM32BlinkLED",
  platforms: [.macOS(.v11)],
  products: [
    .executable(name: "STM32BlinkLED", targets: ["STM32BlinkLED"])
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-mmio", branch: "main"),
  ],
  targets: [
    .executableTarget(
      name: "STM32BlinkLED",
      dependencies: ["Registers", "Support"]),
    .target(
      name: "Registers",
      dependencies: [.product(name: "MMIO", package: "swift-mmio")]),
    .target(
      name: "Support"),
  ],
  swiftLanguageModes: [.v5]
)
