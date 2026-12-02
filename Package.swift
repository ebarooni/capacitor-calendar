// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EbarooniCapacitorCalendar",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "EbarooniCapacitorCalendar",
            targets: ["CapacitorCalendarPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorCalendarPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Plugin"),
        .testTarget(
            name: "CapacitorCalendarPluginTests",
            dependencies: ["CapacitorCalendarPlugin"],
            path: "ios/Tests")
    ]
)
