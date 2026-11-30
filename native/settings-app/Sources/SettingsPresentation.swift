import AppKit
import CoreGraphics

struct SettingsDisplay: Equatable {
    let displayID: UInt32
    let isBuiltIn: Bool
    let runtimeIdentity: String
    let frame: CGRect
    let visibleFrame: CGRect
}

enum SettingsPresentation {
    static func builtInDisplay(in displays: [SettingsDisplay]) -> SettingsDisplay? {
        displays.first { $0.isBuiltIn && $0.displayID != 0 }
    }

    @MainActor
    static func liveDisplays() -> [SettingsDisplay] {
        NSScreen.screens.compactMap { screen in
            let displayID = (
                screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber
            )?.uint32Value ?? 0
            guard displayID != 0 else { return nil }
            return SettingsDisplay(
                displayID: displayID,
                isBuiltIn: CGDisplayIsBuiltin(displayID) != 0,
                runtimeIdentity: runtimeIdentity(for: displayID),
                frame: screen.frame,
                visibleFrame: screen.visibleFrame
            )
        }
    }

    static func runtimeIdentity(for displayID: CGDirectDisplayID) -> String {
        guard let rawUUID = CGDisplayCreateUUIDFromDisplayID(displayID) else {
            return "display:\(displayID)"
        }
        let uuid = rawUUID.takeRetainedValue()
        return CFUUIDCreateString(nil, uuid) as String? ?? "display:\(displayID)"
    }
}
