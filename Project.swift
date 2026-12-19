import ProjectDescription

let project = Project(
    name: "Lire",
    packages: [
        .local(path: "Packages/BookCore")
    ],
    targets: [
        .target(
            name: "Lire",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.Lire",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "Lire/Sources",
                "Lire/Resources",
            ],
            dependencies: [
                .package(product: "BookCore")
            ]
        ),
        .target(
            name: "LireTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.LireTests",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            buildableFolders: [
                "Lire/Tests"
            ],
            dependencies: [.target(name: "Lire")]
        ),
    ]
)
