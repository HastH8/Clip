import AppKit
import ClipCore
import SwiftUI

struct StatusMenu: View {
    let model: ClipAppModel
    @Environment(\.openSettings) private var openSettings

    var body: some View {
        CaptureMenuItems(model: model)

        Divider()

        Button("Settings…") {
            NSApp.activate()
            openSettings()
        }
        .keyboardShortcut(",", modifiers: .command)

        Button("Quit Clip") {
            NSApp.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }
}

struct CaptureMenuItems: View {
    let model: ClipAppModel

    var body: some View {
        ForEach(CaptureMode.allCases) { mode in
            Button {
                model.performCapture(mode)
            } label: {
                // Carbon owns the key binding. Show it without adding a second handler.
                if let shortcut = model.shortcuts[mode] {
                    Text("\(String(localized: mode.title)) (\(shortcut.description))")
                } else {
                    Text(mode.title)
                }
            }
        }
    }
}
