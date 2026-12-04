# Clicker for NetCast — iOS

Native SwiftUI client prototype with an Apple TV Remote-inspired dark clickpad layout. The visual design is original and uses standard SF Symbols; it does not copy Apple's assets.

## Status
This first milestone establishes the iOS interface and Xcode project generation. Device discovery, NetCast ROAP/UDAP pairing, remote command transport, apps, keyboard and media transfer are not yet connected to this iOS target. The original Kotlin protocol implementation remains unchanged and is the reference for subsequent porting.

## Build
Install XcodeGen, then run `xcodegen generate --spec ios/project.yml` and open `ios/ClickerNetCast.xcodeproj`. GitHub Actions builds an unsigned iOS Simulator app artifact. This is not an installable device IPA; signing requires an Apple Developer certificate and provisioning profile.
