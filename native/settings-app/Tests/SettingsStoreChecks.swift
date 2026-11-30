import SwiftUI

@main
struct SettingsStoreChecks {
    @MainActor static func main() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        let configURL = dir.appendingPathComponent("config.json")
        let dockURL = dir.appendingPathComponent("dock.json")
        try Data(#"{"dock_items":[{"name":"Other","key":"1"}]}"#.utf8).write(to: configURL)
        try Data(#"[{"name":"WorkBuddy","pos":{"x":10}},{"name":"Other","pos":{"x":20}}]"#.utf8).write(to: dockURL)
        let store = SettingsStore(arguments: ["--config", configURL.path, "--dock-cache", dockURL.path])
        precondition(store.rows[0].key == "2")
        store.update(rowID: "WorkBuddy", screen: "side_right", position: "right_half")
        precondition(store.canSave)
        store.save()
        precondition(store.errorText.isEmpty)
        precondition(store.rows[0].screen == "side_right" && store.rows[0].position == "right_half")
        precondition(store.rows[0].fallback && store.rows[0].key == "2")
        store.save()
        let json = try JSONSerialization.jsonObject(with: Data(contentsOf: configURL)) as! [String: Any]
        let item = (json["dock_items"] as! [[String: Any]]).first { $0["name"] as? String == "WorkBuddy" }!
        precondition(item["key"] == nil && item["placement"] as? String == "side_right_right_half")
        store.update(rowID: "WorkBuddy", key: "Q")
        store.save()
        store.update(rowID: "WorkBuddy", key: "")
        store.save()
        precondition(store.rows[0].key == "2" && store.rows[0].screen == "side_right")

        let builtInFrame = NSRect(x: 0, y: 74, width: 1512, height: 875)
        let displays = [
            SettingsDisplay(
                displayID: 3,
                isBuiltIn: false,
                runtimeIdentity: "external-display",
                frame: NSRect(x: 1954, y: 982, width: 2048, height: 1152),
                visibleFrame: NSRect(x: 1954, y: 982, width: 2048, height: 1122)
            ),
            SettingsDisplay(
                displayID: 1,
                isBuiltIn: true,
                runtimeIdentity: "built-in-display",
                frame: NSRect(x: 0, y: 0, width: 1512, height: 982),
                visibleFrame: builtInFrame
            )
        ]
        let selected = SettingsPresentation.builtInDisplay(in: displays)
        precondition(selected?.runtimeIdentity == "built-in-display")
        precondition(selected?.visibleFrame == builtInFrame)

        var activationCount = 0
        let coordinator = SettingsWindowCoordinator(
            displayProvider: { displays },
            activateApp: { activationCount += 1 }
        )
        let window = FakeSettingsWindow(frame: NSRect(x: 40, y: 40, width: 840, height: 560))
        coordinator.present()
        coordinator.register(window)
        coordinator.register(window)
        coordinator.present()
        precondition(coordinator.window === window)
        precondition(coordinator.acceptedWindowRegistrations == 1)
        precondition(window.appliedFrames == [builtInFrame, builtInFrame])
        precondition(window.bringToFrontCount == 2)
        precondition(activationCount == 2)

        print("Settings save/reload/re-save, clear key, numeric collision, built-in placement and window reuse passed")
    }
}

private final class FakeSettingsWindow: SettingsWindowHandle {
    var frame: NSRect
    private(set) var appliedFrames: [NSRect] = []
    private(set) var bringToFrontCount = 0

    init(frame: NSRect) {
        self.frame = frame
    }

    func applyFrame(_ frame: NSRect) {
        self.frame = frame
        appliedFrames.append(frame)
    }

    func bringToFront() {
        bringToFrontCount += 1
    }
}
