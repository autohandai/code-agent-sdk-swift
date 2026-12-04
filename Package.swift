// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AgentSDK",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
    ],
    products: [
        .library(name: "AutohandInference", targets: ["AutohandInference"]),
        .library(
            name: "AgentSDK",
            targets: ["AgentSDK"]
        ),
        .executable(
            name: "agent-sdk-benchmark",
            targets: ["AgentSDKBenchmark"]
        ),
    ],
    targets: [
        .target(name: "AutohandInference", path: "Inference"),
        .testTarget(name: "AutohandInferenceTests", dependencies: ["AutohandInference"], path: "InferenceTests"),
        .target(
            name: "AgentSDK",
            dependencies: ["AutohandInference"],
            path: "Sources"
        ),
        .testTarget(
            name: "AgentSDKTests",
            dependencies: ["AgentSDK"],
            path: "Tests",
            exclude: ["fixtures"]
        ),
        .executableTarget(
            name: "AgentSDKBenchmark",
            dependencies: ["AgentSDK"],
            path: "Benchmarks",
            exclude: ["fixture.c"]
        ),
    ]
)
