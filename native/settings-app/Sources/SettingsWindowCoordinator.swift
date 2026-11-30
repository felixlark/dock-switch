import AppKit

protocol SettingsWindowHandle: AnyObject {
    var frame: NSRect { get }
    func applyFrame(_ frame: NSRect)
    func bringToFront()
}

extension NSWindow: SettingsWindowHandle {
    func applyFrame(_ frame: NSRect) {
        setFrame(frame, display: true, animate: false)
    }

    func bringToFront() {
        if isMiniaturized {
            deminiaturize(nil)
        }
        makeKeyAndOrderFront(nil)
    }
}

@MainActor
final class SettingsWindowCoordinator: NSObject {
    static let shared = SettingsWindowCoordinator()

    private let displayProvider: @MainActor () -> [SettingsDisplay]
    private let activateApp: @MainActor () -> Void
    private var observedWindowIdentity: ObjectIdentifier?
    private var isObservingNotification = false
    private(set) weak var window: (any SettingsWindowHandle)?
    private(set) var acceptedWindowRegistrations = 0

    init(
        displayProvider: (@MainActor () -> [SettingsDisplay])? = nil,
        activateApp: (@MainActor () -> Void)? = nil
    ) {
        self.displayProvider = displayProvider ?? SettingsPresentation.liveDisplays
        self.activateApp = activateApp ?? { NSApp.activate(ignoringOtherApps: true) }
        super.init()
    }

    func start() {
        guard !isObservingNotification else { return }
        DistributedNotificationCenter.default().addObserver(
            self,
            selector: #selector(handlePresentationRequest(_:)),
            name: AppIdentity.current.settingsPresentationNotification,
            object: nil
        )
        isObservingNotification = true
    }

    func register(_ window: SettingsWindowHandle) {
        let identity = ObjectIdentifier(window)
        if observedWindowIdentity == identity, self.window != nil {
            return
        }
        observedWindowIdentity = identity
        self.window = window
        acceptedWindowRegistrations += 1
        present()
    }

    func present() {
        guard let window else { return }
        if let display = SettingsPresentation.builtInDisplay(in: displayProvider()) {
            window.applyFrame(display.visibleFrame)
        }
        window.bringToFront()
        activateApp()
    }

    @objc private func handlePresentationRequest(_ notification: Notification) {
        present()
    }
}
