import CoreGraphics

@MainActor
public protocol ScreenCapturePermissionChecking {
    func isGranted() -> Bool
    func requestAccess() -> Bool
}

public struct SystemScreenCapturePermission: ScreenCapturePermissionChecking {
    public init() {}

    public func isGranted() -> Bool {
        CGPreflightScreenCaptureAccess()
    }

    public func requestAccess() -> Bool {
        CGRequestScreenCaptureAccess()
    }
}
