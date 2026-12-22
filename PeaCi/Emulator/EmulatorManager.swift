import Foundation

/// Coordinates the native emulator backend.
///
/// The QEMU integration will be added behind this boundary after
/// the iOS build and native toolchain are verified.
@MainActor
@Observable
final class EmulatorManager {
    private(set) var isAvailable = false

    var statusText: String {
        isAvailable ? "Emulator core ready" : "Emulator core not integrated"
    }
}
