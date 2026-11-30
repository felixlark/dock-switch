import SwiftUI

@main
struct DockSwitchSettingsApp: App {
    @NSApplicationDelegateAdaptor(SettingsAppDelegate.self) private var appDelegate
    @StateObject private var store = SettingsStore(arguments: CommandLine.arguments)

    var body: some Scene {
        Window("Dock Switch Settings", id: "settings") {
            SettingsRootView()
                .environmentObject(store)
                .frame(minWidth: 840, minHeight: 560)
                .background(SettingsWindowAccessor { window in
                    SettingsWindowCoordinator.shared.register(window)
                })
        }
        .windowStyle(.titleBar)
        .commands {
            CommandGroup(replacing: .appSettings) {
                Button("Reload") {
                    store.load()
                }
                .keyboardShortcut("r", modifiers: [.command])
            }
        }
    }
}

@MainActor
final class SettingsAppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        SettingsWindowCoordinator.shared.start()
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        SettingsWindowCoordinator.shared.present()
        return false
    }
}

private struct SettingsWindowAccessor: NSViewRepresentable {
    let onWindow: (NSWindow) -> Void

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        attachWindow(from: view)
        return view
    }

    func updateNSView(_ view: NSView, context: Context) {
        attachWindow(from: view)
    }

    private func attachWindow(from view: NSView) {
        DispatchQueue.main.async {
            guard let window = view.window else { return }
            onWindow(window)
        }
    }
}
