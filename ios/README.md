# iClick for LG NetCast

**iClick** is an independent iOS companion project for exploring remote-control support for older LG NetCast televisions. Its visual direction takes cues from Apple's restrained interface language without using Apple branding or copying Apple's Remote app artwork.

## Current preview

- Native SwiftUI interface for iPhone (iOS 16+)
- Dark, glass-like remote layout with a directional clickpad
- Separate Remote, Apps, Keyboard and Settings areas
- App display name and bundle identity: **iClick**
- Custom iClick app icon, drawn from a public-domain remote-control concept (see [asset credits](ASSET-CREDITS.md))

## Important compatibility and feature status

This first IPA is an **interface preview**, not a finished TV remote. The buttons are placeholders. Network discovery, NetCast protocol negotiation, pairing, key commands, keyboard input, app launching, media transfer and TV-side app installation are not implemented or verified. Arbitrary app injection into NetCast firmware is not advertised as a supported feature.

The original Android/Kotlin project remains separate and is not replaced by this iOS preview. Compatibility with a specific NetCast 4.0 television must be tested against its exact model and firmware.

## Build and download

The GitHub Actions workflow builds an unsigned device-targeted IPA and uploads it as the **iClick-IPA-unsigned** artifact. Unsigned means it is not signed with an Apple development or distribution certificate; installation depends on a compatible sideloading/signing method. This is not an App Store-ready or TestFlight build.

Open the repository's Actions tab, select the latest successful **Build iClick IPA** run, and download the **iClick-IPA-unsigned** artifact. The ZIP contains iClick.ipa.

## Search tags

#iClick #LGNetCast #NetCast #LGTV #LGSmartTV #iOS #iPhone #SwiftUI #TVRemote #RemoteControl #UniversalRemote #SmartTVRemote #AppleStyle #OpenSource #GitHub #CommunityProject #NetCast2011 #NetCast2012 #NetCast2013 #NetCast4 #LegacyTV #OldSmartTV #HomeEntertainment #iOSApp #IPA #Sideloading #LiveContainer
