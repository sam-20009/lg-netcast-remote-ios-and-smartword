# iClick — LG NetCast Remote for iPhone

An independent community project exploring a modern iPhone remote for legacy LG NetCast televisions.

**iClick** uses a clean, Apple-inspired visual language, with its own name and artwork. It is not an Apple or LG product.

## iOS preview build

The iOS project is currently an early SwiftUI interface preview. It includes a directional clickpad layout and Remote, Apps, Keyboard and Settings sections.

- [Open the iOS project and build notes](ios/README.md)
- [View app icon asset credits and CC0 source](ios/ASSET-CREDITS.md)
- [Download the latest iClick IPA build from GitHub Actions](https://github.com/sam-20009/lg-netcast-remote-ios-and-smartword/actions)

In the latest successful Actions run, download the artifact named **iClick-IPA-unsigned**. It contains the iClick.ipa file.

**Important:** the current IPA is unsigned and is only an interface preview. It does not yet control a television. NetCast discovery, pairing, remote commands, keyboard, app launching, media transfer and installation features still need implementation and real-device testing. An unsigned IPA needs a compatible sideloading/signing method.

## Planned development

- Confirm protocol support for specific NetCast generations and firmware
- Implement local network discovery and pairing
- Connect directional, home, back and media commands
- Add keyboard input and supported app-launch features
- Investigate safe, documented media-transfer capabilities

Arbitrary app injection into NetCast firmware is not claimed as a supported capability.

## Search tags

#iClick #LGNetCast #NetCast #LGTV #LGSmartTV #iOS #iPhone #SwiftUI #TVRemote #RemoteControl #UniversalRemote #SmartTVRemote #AppleStyle #OpenSource #GitHub #CommunityProject #NetCast2011 #NetCast2012 #NetCast2013 #NetCast4 #LegacyTV #OldSmartTV #HomeEntertainment #iOSApp #IPA #Sideloading #LiveContainer
