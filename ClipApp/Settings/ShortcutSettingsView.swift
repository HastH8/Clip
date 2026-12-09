import ClipCore
import KeyboardShortcuts
import SwiftUI

struct ShortcutSettingsView: View {
    let model: ClipAppModel

    var body: some View {
        Form {
            Section {
                ForEach(CaptureMode.allCases) { mode in
                    KeyboardShortcuts.Recorder(for: mode.shortcutName, onChange: { _ in
                        model.refreshShortcuts()
                    }) {
                        Text(mode.title)
                    }
                    .shortcutValidation { shortcut in
                        if let otherMode = CaptureMode.allCases.first(where: {
                            $0 != mode && KeyboardShortcuts.getShortcut(for: $0.shortcutName) == shortcut
                        }) {
                            let title = String(localized: otherMode.title)
                            return .disallow(reason: String(localized: "This shortcut is already used by “\(title)”."))
                        }
                        return .allow
                    }
                }
            } footer: {
                Text("These shortcuts work while you use other apps.")
            }
        }
        .formStyle(.grouped)
        .onAppear { model.refreshShortcuts() }
    }
}
