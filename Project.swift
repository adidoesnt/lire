import ProjectDescription

let project = Project(
    name: "Lire",
    targets: [
        .target(
            name: "Lire",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.Lire",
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
            dependencies: []
        ),
        .target(
            name: "LireTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.LireTests",
            infoPlist: .default,
            buildableFolders: [
                "Lire/Tests"
            ],
            dependencies: [.target(name: "Lire")]
        ),
    ]
)
