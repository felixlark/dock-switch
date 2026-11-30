import AppKit
import XCTest
@testable import DockSwitchCore

final class StatusItemInteractionTests: XCTestCase {
    func testPrimaryClickOpensSettings() {
        var events: [String] = []
        let interaction = StatusItemInteraction(
            showLauncher: { events.append("launcher") },
            openSettings: { events.append("settings") },
            quit: { events.append("quit") }
        )

        interaction.handlePrimaryClick(nil)

        XCTAssertEqual(events, ["settings"])
    }

    func testContextMenuKeepsLauncherSettingsAndQuitActions() {
        var events: [String] = []
        let interaction = StatusItemInteraction(
            showLauncher: { events.append("launcher") },
            openSettings: { events.append("settings") },
            quit: { events.append("quit") }
        )
        let menu = interaction.makeMenu()

        XCTAssertEqual(menu.items.map(\.title), ["Show Launcher", "Settings...", "", "Quit"])
        XCTAssertTrue(menu.items[2].isSeparatorItem)
        for index in [0, 1, 3] {
            let item = menu.items[index]
            XCTAssertTrue(item.target as? StatusItemInteraction === interaction)
            _ = interaction.perform(item.action, with: item)
        }
        XCTAssertEqual(events, ["launcher", "settings", "quit"])
    }

    func testRunningSettingsIsReusedInsteadOfLaunchedAgain() {
        XCTAssertEqual(SettingsLaunchPolicy.plan(runningInstances: 0), .launch)
        XCTAssertEqual(SettingsLaunchPolicy.plan(runningInstances: 1), .activateExisting)
        XCTAssertEqual(SettingsLaunchPolicy.plan(runningInstances: 2), .activateExisting)
    }
}
