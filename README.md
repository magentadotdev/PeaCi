# PeaCi

**Your PC. Your pocket.**

PeaCi is an experimental, on-device PC emulation project for iPhone. The long-term goal is to explore running desktop operating systems and PC software locally, with experimental VR compatibility as a later research direction.

## Project status

PeaCi is at the initial application-scaffolding stage. The current app is a native SwiftUI shell; it does **not** yet contain QEMU, boot an operating system, run Steam, or support SteamVR.

## Initial technical direction

- **App/UI:** SwiftUI
- **Native emulation layer:** C/C++
- **Build automation:** GitHub Actions on macOS
- **Emulation research:** QEMU and iOS-compatible integration options
- **Acceleration research:** optional JIT where the device, iOS version, signing method, and launch environment permit it
- **Graphics research:** investigate viable rendering paths on iOS before choosing an implementation

## Development milestones

1. Establish a reproducible iOS build.
2. Add a native emulator-core boundary and a small, testable C/C++ component.
3. Evaluate QEMU integration and its licensing/build requirements.
4. Boot a minimal guest system on a real iPhone.
5. Investigate graphics, input, and performance.
6. Explore Steam compatibility; investigate VR only after the foundations work.

## Important constraints

iOS restricts executable memory, background execution, device access, and virtualization. JIT availability is conditional and does not remove those platform restrictions. A successful app build is not evidence that a guest OS, Windows, Steam, or SteamVR will run.

The first CI artifact is an **unsigned development build**. It is useful for validating compilation but is not directly installable until it is signed through an appropriate Apple signing workflow.

## Building

The GitHub Actions workflow uses XcodeGen to generate an Xcode project from `project.yml`, then compiles the app on a macOS runner.

For local development on macOS:

```sh
brew install xcodegen
xcodegen generate
xcodebuild -project PeaCi.xcodeproj -scheme PeaCi -sdk iphonesimulator -configuration Debug build
```

## License

No project license has been selected yet. Third-party dependencies will retain their own licenses; review them before redistribution.
