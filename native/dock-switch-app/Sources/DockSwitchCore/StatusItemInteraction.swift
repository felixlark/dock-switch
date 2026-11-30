import AppKit

public enum SettingsLaunchPlan: Equatable {
    case activateExisting
    case launch
}

public enum SettingsLaunchPolicy {
    public static func plan(runningInstances: Int) -> SettingsLaunchPlan {
        runningInstances > 0 ? .activateExisting : .launch
    }
}

public final class StatusItemInteraction: NSObject {
    public typealias Handler = () -> Void

    private let showLauncherHandler: Handler
    private let openSettingsHandler: Handler
    private let quitHandler: Handler

    public init(
        showLauncher: @escaping Handler,
        openSettings: @escaping Handler,
        quit: @escaping Handler
    ) {
        showLauncherHandler = showLauncher
        openSettingsHandler = openSettings
        quitHandler = quit
    }

    @objc public func handlePrimaryClick(_ sender: Any?) {
        openSettingsHandler()
    }

    @objc public func handleShowLauncher(_ sender: Any?) {
        showLauncherHandler()
    }

    @objc public func handleOpenSettings(_ sender: Any?) {
        openSettingsHandler()
    }

    @objc public func handleQuit(_ sender: Any?) {
        quitHandler()
    }

    public func makeMenu() -> NSMenu {
        let menu = NSMenu()

        let showLauncher = NSMenuItem(
            title: "Show Launcher",
            action: #selector(handleShowLauncher(_:)),
            keyEquivalent: ""
        )
        showLauncher.target = self
        menu.addItem(showLauncher)

        let settings = NSMenuItem(
            title: "Settings...",
            action: #selector(handleOpenSettings(_:)),
            keyEquivalent: ","
        )
        settings.target = self
        menu.addItem(settings)

        menu.addItem(.separator())

        let quit = NSMenuItem(title: "Quit", action: #selector(handleQuit(_:)), keyEquivalent: "q")
        quit.target = self
        menu.addItem(quit)
        return menu
    }
}
