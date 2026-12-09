import AppKit
import SwiftUI

@main
struct ClipApp: App {
    @NSApplicationDelegateAdaptor(ClipAppDelegate.self) private var delegate

    var body: some Scene {
        MenuBarExtra("Clip", systemImage: "viewfinder") {
            StatusMenu(model: delegate.model)
        }
        .menuBarExtraStyle(.menu)

        Settings {
            ClipSettingsView(model: delegate.model)
        }
        .commands {
            CommandMenu("Capture") {
                CaptureMenuItems(model: delegate.model)
            }
        }
    }
}

@MainActor
final class ClipAppDelegate: NSObject, NSApplicationDelegate {
    let model = ClipAppModel()

    func applicationDidFinishLaunching(_ notification: Notification) {
        model.applyDockPreference()
        model.refreshPermission()
        model.registerHotkeys()
    }

    func applicationDidBecomeActive(_ notification: Notification) {
        model.refreshPermission()
    }
}
