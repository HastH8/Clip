import ClipCore
import Foundation
import KeyboardShortcuts

extension CaptureMode {
    var title: LocalizedStringResource {
        switch self {
        case .region: "Capture Region"
        case .window: "Capture Window"
        case .screen: "Capture Screen"
        case .repeatRegion: "Repeat Last Region"
        case .ocr: "Copy Text from Screen"
        }
    }

    @MainActor
    var shortcutName: KeyboardShortcuts.Name {
        switch self {
        case .region: .captureRegion
        case .window: .captureWindow
        case .screen: .captureScreen
        case .repeatRegion: .repeatRegion
        case .ocr: .captureText
        }
    }
}

extension KeyboardShortcuts.Name {
    static let captureRegion = Self("captureRegion", initial: .init(.r, modifiers: [.control, .shift, .command]))
    static let captureWindow = Self("captureWindow", initial: .init(.w, modifiers: [.control, .shift, .command]))
    static let captureScreen = Self("captureScreen", initial: .init(.s, modifiers: [.control, .shift, .command]))
    static let repeatRegion = Self("repeatRegion", initial: .init(.e, modifiers: [.control, .shift, .command]))
    static let captureText = Self("captureText", initial: .init(.t, modifiers: [.control, .shift, .command]))
}
