import SwiftUI

struct ClipSettingsView: View {
    @Bindable var model: ClipAppModel

    var body: some View {
        TabView {
            Form {
                Toggle("Hide Dock icon", isOn: $model.hideDockIcon)
            }
            .formStyle(.grouped)
            .tabItem { Label("General", systemImage: "gearshape") }

            ShortcutSettingsView(model: model)
                .tabItem { Label("Shortcuts", systemImage: "keyboard") }

            CapturePermissionView(model: model)
                .tabItem { Label("Capture", systemImage: "viewfinder") }

            placeholder("No editor settings yet.")
                .tabItem { Label("Editor", systemImage: "pencil.tip") }

            placeholder("No output settings yet.")
                .tabItem { Label("Output", systemImage: "square.and.arrow.up") }

            placeholder("No redaction settings yet.")
                .tabItem { Label("Redaction", systemImage: "eye.slash") }

            Form {
                if let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String {
                    LabeledContent("Version", value: version)
                }
            }
            .formStyle(.grouped)
            .tabItem { Label("About", systemImage: "info.circle") }
        }
        .frame(minWidth: 600, minHeight: 300)
    }

    private func placeholder(_ message: LocalizedStringResource) -> some View {
        Form {
            Text(message)
                .foregroundStyle(.secondary)
        }
        .formStyle(.grouped)
    }
}
