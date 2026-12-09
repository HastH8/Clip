public enum CaptureMode: String, CaseIterable, Identifiable, Sendable {
    case region
    case window
    case screen
    case repeatRegion
    case ocr

    public var id: Self { self }
}
