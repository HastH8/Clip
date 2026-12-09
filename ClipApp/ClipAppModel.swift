import AppKit
import ClipCore
import KeyboardShortcuts
import Observation
import os

@MainActor
@Observable
final class ClipAppModel {
    private static let hideDockKey = "hideDockIcon"

    private let permission: any ScreenCapturePermissionChecking
    private let defaults: UserDefaults
    private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "org.clipapp.Clip", category: "Lifecycle")
    private var isShowingCaptureAlert = false

    private(set) var hasScreenCaptureAccess = false
    private(set) var shortcuts: [CaptureMode: KeyboardShortcuts.Shortcut] = [:]
    var hideDockIcon: Bool {
        didSet {
            guard applyDockPreference() else {
                hideDockIcon = oldValue
                return
            }
            defaults.set(hideDockIcon, forKey: Self.hideDockKey)
        }
    }

    init(
        permission: any ScreenCapturePermissionChecking = SystemScreenCapturePermission(),
        defaults: UserDefaults = .standard
    ) {
        self.permission = permission
        self.defaults = defaults
        hideDockIcon = defaults.bool(forKey: Self.hideDockKey)
    }

    @discardableResult
    func applyDockPreference() -> Bool {
        let policy: NSApplication.ActivationPolicy = hideDockIcon ? .accessory : .regular
        guard NSApp.activationPolicy() != policy else { return true }
        guard NSApp.setActivationPolicy(policy) else {
            logger.error("Could not change the activation policy.")
            return false
        }
        return true
    }

    func registerHotkeys() {
        for mode in CaptureMode.allCases {
            KeyboardShortcuts.onKeyUp(for: mode.shortcutName) { [weak self] in
                self?.performCapture(mode)
            }
        }
        refreshShortcuts()
    }

    func refreshShortcuts() {
        shortcuts = CaptureMode.allCases.reduce(into: [:]) { shortcuts, mode in
            shortcuts[mode] = KeyboardShortcuts.getShortcut(for: mode.shortcutName)
        }
    }

    func refreshPermission() {
        hasScreenCaptureAccess = permission.isGranted()
    }

    func requestPermission() {
        _ = permission.requestAccess()
        refreshPermission()
    }

    func openScreenRecordingSettings() {
        guard let url = URL(
            string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture"
        ) else { return }

        if !NSWorkspace.shared.open(url) {
            logger.error("Could not open Screen Recording settings.")
            let alert = NSAlert()
            alert.messageText = String(localized: "Couldn’t open Screen Recording settings")
            alert.informativeText = String(localized: "In System Settings, choose Privacy & Security, then Screen Recording.")
            alert.addButton(withTitle: String(localized: "OK"))
            alert.runModal()
        }
    }

    func performCapture(_ mode: CaptureMode) {
        guard !isShowingCaptureAlert else { return }
        isShowingCaptureAlert = true
        defer { isShowingCaptureAlert = false }

        refreshPermission()
        logger.debug("Received capture action: \(mode.rawValue, privacy: .public)")
        let alert = NSAlert()
        if hasScreenCaptureAccess {
            alert.messageText = String(localized: mode.title)
            alert.informativeText = String(localized: "Screen capture is unavailable in this build.")
            alert.addButton(withTitle: String(localized: "OK"))
        } else {
            alert.messageText = String(localized: "Allow screen recording for Clip")
            alert.informativeText = String(localized: "Clip needs access to take screenshots. Your screenshots stay on this Mac.")
            alert.addButton(withTitle: String(localized: "Open System Settings"))
            alert.addButton(withTitle: String(localized: "Cancel"))
        }

        NSApp.activate()
        let response = alert.runModal()
        if !hasScreenCaptureAccess && response == .alertFirstButtonReturn {
            openScreenRecordingSettings()
        }
    }
}
