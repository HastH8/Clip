import SwiftUI

struct CapturePermissionView: View {
    let model: ClipAppModel

    var body: some View {
        Form {
            Section("Screen Recording") {
                if model.hasScreenCaptureAccess {
                    Label("Access granted", systemImage: "checkmark.circle")
                } else {
                    Text("Clip needs access to take screenshots. Your screenshots stay on this Mac.")
                        .foregroundStyle(.secondary)
                    Button("Request Access", action: model.requestPermission)
                }
                Button("Open System Settings", action: model.openScreenRecordingSettings)
            }
        }
        .formStyle(.grouped)
        .task {
            // System Settings can update access while this window is still visible.
            while !Task.isCancelled {
                model.refreshPermission()
                do {
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    return
                }
            }
        }
    }
}
