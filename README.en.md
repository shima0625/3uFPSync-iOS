<h1 align="center">3uFPSync-iOS</h1>

<p align="center">
  <img src="docs/icon.png" width="160" alt="3uFPSync-iOS">
</p>

[日本語](README.md) | [简体中文](README.zh-Hans.md) | English

> [!IMPORTANT]
> **This fork is archived.** Its goal — i4 (a775) support — has been merged into upstream [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS), which now also supports classic pairing on iOS 15/16. Please use upstream from now on.

> [!CAUTION]
> **This project is developed through "vibe coding": asking generative AI to generate and modify code. The code and documentation include AI-generated content.**

> On top of upstream ([soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)), this fork adds **three authorization routes (3u / aid / i4)**, a **built-in a775 account with c1f2⇄a775 conversion**, **anonymization (removing iTunesMetadata)**, and **generating/exporting an anonymized package without installing**. It also bundles the i4 (a775) build of LocalDevVPN (source: [LiveContainer](https://livecontainer.github.io/docs/guides/install-localdevvpn)).

> The Japanese version is the original. This and the other non-Japanese versions were translated from the Japanese with generative AI.

An on-device installer for FairPlay-encrypted IPAs. Forked from [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS), whose own upstream is [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync).

## What This App Does

- **Wireless pairing**: On iOS 27 you can pair the device with itself, and the pairing code appears in the app and the Dynamic Island. Importing a remote pairing file made on a computer also works.
- **Built-in loopback**: The app has its own loopback tunnel. You can reach local services without installing external apps such as LocalDevVPN or StikDebug. You can also keep using an external loopback.
- **Device authorization (aid / 3uTools / i4)**: Tap install or "Re-authorize" and the app runs AirFair sync through the selected service, writing the FairPlay authorization into this device's keybag. The default is aid. On an authorized device, adding another encrypted IPA of the same route skips online authorization automatically. If the authorization has expired, the app re-authorizes and retries on its own.
- **One-tap LocalDevVPN install**: A processed LocalDevVPN is bundled. 3uTools uses the c1f2 build and i4 uses the a775 build. If it is already on the device, the install is skipped.
- **Install encrypted IPAs**: Choose an encrypted IPA on the "Install" page and the app processes and installs it according to the route. Multiple selection, batch install, and remembering imported IPAs are supported.
- **Generate an anonymized package (without installing)**: Select an IPA, turn on "Generate only", and you can build the package without pairing or a device. It is generated on the spot for the chosen route (c1f2 for 3uTools, a775 for i4) and exported to the Files app or elsewhere. aid installs the original as-is, so it does not support generation.
- **Open IPAs from other apps**: Supports the system "Open in / Share" document type (the IPA UTI is `com.apple.itunes.ipa`). No share extension or App Group is needed.
- **Tunnel status**: The top of the Install page shows whether a tunnel is currently usable, counting both built-in and external loopbacks.
- **Multiple languages**: Follows the system language by default. Under "Settings → Language" you can choose 简体中文 / 繁體中文 / English / 日本語 / 한국어 / Español / العربية. Unsupported languages fall back to English.

## Which IPAs Can Be Installed

**Can be installed**

- **Encrypted IPAs downloaded with 3uTools**: the package has `SC_Info/*.sinf`, its `priv` can be opened with the c1f2 credential, and its SINF is compatible with the standard layout. Once selected, the app processes and installs it automatically.
- **App Store originals encrypted with another account**: enter that account's 32-hex FairPlay credential under "Settings → Source Credential (源凭証)". The app first tries c1f2; if that fails, it opens `priv` with the source credential and re-wraps it to c1f2 or a775. The original must be unmodified and the SINF compatible.
- The bundled LocalDevVPN (c1f2 and a775 builds).

> Upstream 3uFPSync only released and verified a single sample, LocalDevVPN, and has no general-purpose repackaging tool. This app implements automatic processing with the same method. Because SINF versions and extension layouts differ between apps, not every package is guaranteed to succeed. Incompatible ones are detected and the install is refused.

**Cannot be installed**

- An original encrypted with another account when no source credential is entered. The app cannot open it and shows "This IPA's SINF is not encrypted with a c1f2 credential".
- An IPA that is already decrypted and has no `SC_Info/*.sinf`.
- Apps too old for, or incompatible with, this device. They may install but fail to launch.

**Why.** The key written into the device (a keybag entry) corresponds to a specific account (c1f2 or a775). Only a package encrypted with that account can be reworked into a form that matches the key. A package from another account has no original key and cannot be reworked.

## About the Source Credential (源凭証)

- The source credential is an **Apple ID–level FairPlay account credential** (16 bytes = 32 hex digits). It is not a device UDID, a device key, or an Apple ID password.
- Any jailbroken device signed in to the same Apple ID that downloaded the IPA will do, regardless of which device exported it. The app only looks at the 32 hex digits.
- A credential from a different Apple ID cannot open it, and the app shows "The provided source credential cannot decrypt it (wrong credential, or not a package of the matching account)".
- Only the raw 16 bytes exported by a tool work (32 hex digits, or `credential.bin` converted to hex). A device-bound encrypted blob or an Apple ID password does not.
- The source credential is stored only in the device Keychain and is never sent to a server.

**How to extract it (do this against your own account and your own device)**

- [londek/ipadecrypt](https://github.com/londek/ipadecrypt) (written in Go): `ipadecrypt bootstrap` extracts the 16-byte account credential from a jailbroken device over SSH. The result is saved to `~/.ipadecrypt/credentials/*.bin`. Convert that `.bin` to hex and paste it into "Settings → Source Credential".
- [EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt) (`credential-retrieval`): extracts the account credential (the core4 keybag) on a jailbroken device.

## Anonymization (Removing iTunesMetadata)

The bundled c1f2 / a775 builds of LocalDevVPN have no `iTunesMetadata.plist` (no buyer DSID, Apple ID, or name). The app's generation and repackaging also remove `iTunesMetadata.plist` from the output to keep the same anonymity. Only `.sinf` is tied to the account; the `.supf` files do not depend on it.

## How to Use

1. Open 3uFPSync-iOS and pair under "Settings" (wireless pairing is easy on iOS 27).
2. Under "Settings → Authorization Service", choose a route (aid / 3uTools / i4). To handle another account's original, enter its credential under "Settings → Source Credential".
3. On the Install page, turn on "Built-in Loopback". If you already use an external loopback app, that is fine too.
4. To install LocalDevVPN, tap "Install LocalDevVPN". For another encrypted IPA, tap "Choose IPA File", select it in the list, and tap "Install IPA". Multiple IPAs install one after another.
5. To get only the output without installing, select the IPA, turn on "Generate only", and tap "Generate and export" to choose a destination (no pairing needed).
6. Progress is shown per stage. On failure the reason is displayed, and the log is under "Settings → Install Log".

## About the Authorization Service

Each route fixes the server it syncs with and the target account it rebuilds to.

| Route | Authorization server | Target account (SINF selector) |
|---|---|---|
| aid | `aid.aidserv.cn` | unchanged (original DSID) |
| 3uTools | `a2-s.3u.com` | c1f2 (`user=e3cfae50 key=00000002`) |
| i4 | `a2-s.i4.cn` | a775 (`user=a775eea7 key=00000005`) |

- The default is **aid** (`aid.aidserv.cn`). After aid authorization you can install c1f2 3uTools-encrypted packages.
- **The 3uTools endpoint (a1-s / a2-s.3u.com) is currently unavailable.** It is kept as "3uTools (fallback)" and can be switched back to if it recovers.
- **i4** uses `a2-s.i4.cn`, running the same PackType protocol as 3uTools against a different endpoint. It authorizes a775 packages.
- `aid DSID` defaults to 0, meaning the aid server's default account. It normally does not need changing.
- After authorization succeeds, later c1f2 / a775 encrypted IPAs skip online authorization. Only a new device, an erase/restore, or a manual "Re-authorize" needs the network.

## Does the Authorization Stay Valid?

- Once written, the authorization **survives an ordinary reboot, a system update, and reinstalling the app**.
- Only **erasing the device, a factory reset, or restoring a backup** clears it. If it is cleared, tap "Settings → Device Authorization → Re-authorize".
- "Settings → Device Authorization" shows the current status and the time of the last authorization.

## Known Limitations

- Installation needs a **remote pairing record** (wireless pairing or an imported remote pairing file). A traditional lockdown pairing can read information but cannot install.
- Encrypted IPAs are supported when `priv` opens with the **c1f2 credential** or the **source credential** entered in Settings and the SINF is compatible. Regular 3uTools packages are the former. SINF versions and structures differ between apps and are not verified individually. Originals without a matching source credential, decrypted packages, and packages with a special or unreadable SINF do not work.
- Generation alone needs no pairing or device. However, installing a generated a775 package on a device still requires that device to have passed i4 authorization. Rebuilding the key is not enough.
- The first time the built-in loopback is turned on, allow the VPN configuration in the system prompt.
- Re-signing requires the entitlements described below.
- If the built-in loopback VPN is running during installation, stop it before installing a new version.

## Signing Notes

CI builds an **unsigned** IPA. When re-signing, inject:

- Main app `FPSync.app`: `Support/FPSync.entitlements`
- Loopback extension `PlugIns/FPSyncTunnel.appex`: `Support/FPSyncTunnel.entitlements` (same Team ID / profile as the main app)

The built-in loopback needs `com.apple.developer.networking.networkextension` (packet-tunnel-provider) and `com.apple.developer.networking.vpn.api` (allow-vpn). Without them, turn off the built-in loopback and use an external loopback. Opening IPAs from other apps uses the system document type (`com.apple.itunes.ipa`), so no App Group or share extension is needed.

## Technical Notes

- **Routes and target accounts**: 3u maps to c1f2, i4 to a775, and aid to the original DSID. Server authorization is based on the device certificate and DSID / UDID; there is no static client key.
- **Two-step install**: both syncing the account into the device keybag (server authorization) and personalizing the IPA to that account are required. Even after rebuilding locally to a775, the install fails unless the device has passed i4 authorization.
- **SINF structure**: only `.sinf` is tied to the account. The `.supf` files do not depend on it and are shared by c1f2 and a775. Re-personalization rebuilds only the selector / name and `priv` (`priv` is AES-128-CBC, `K_aes = credential XOR 0x30`, IV = `MD5(name + iviv)`); clear data such as the work key is preserved.
- **About a775**: a775 is a shared account key, not a personal one, of the same kind as c1f2 (a public value). This fork bundles it (`SINFProcessor.Target.a775` in `FPSync/IPA/SINF.swift`). It was obtained by adapting `credential-retrieval` from `fairplay-decrypt` to run over Wi‑Fi SSH against a device, and confirmed by decrypting a known sample's `priv` into `clear` (which begins with the magic `itun`).

## Layout

- `FPSync/`: install flow and UI
- `FPSync/IPA/`: SINF rewriting and ZIP rebuilding inside the IPA (`SINFProcessor.Target` defines c1f2 and a775)
- `Shared/`: protocol and shared models, `L10n.swift` (localization; unsupported languages fall back to English)
- `FPSyncTunnel/`: built-in loopback extension
- `FPSyncWidgets/`: Dynamic Island extension for the wireless pairing PIN
- `Tests/ProtocolTests/`, `Tests/IPATests/`: tests for the protocol and IPA processing
- `Resources/`: bundled `LocalDevVPN_1.3.0.c1f2.ipa` / `LocalDevVPN_1.3.0.a775.ipa` (source: [`Resources/LocalDevVPN-SOURCE.md`](Resources/LocalDevVPN-SOURCE.md))

## Building

GitHub Actions is pinned to Xcode 27. It runs the protocol tests and IPA tests with `swiftc`, then builds an unsigned IPA and uploads it as an artifact. The Xcode project is generated from `project.yml` by XcodeGen 2.49.1.

## Credits and Tools

- Underlying device communication: the FFI from [jkcoxson/idevice](https://github.com/jkcoxson/idevice) (MIT)
- SINF format reference: [EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt), [vnc0/fairplay-scinfo](https://github.com/vnc0/fairplay-scinfo)
- Account credential extraction: [londek/ipadecrypt](https://github.com/londek/ipadecrypt), EthanArbuckle/fairplay-decrypt (`credential-retrieval`)
- Protocol research and the LocalDevVPN sample: [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync) (MIT)
- aid authorization protocol, aid-cli, and sample IPAs (`h1.0.25.ipa`, `tonbu11.1.0.ipa`, `ChatGPT 1.2023.21 1.ipa`): [aidserv/aid](https://github.com/aidserv/aid) (Apache-2.0)
- Forked from: [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)
- Source of the bundled a775 LocalDevVPN: [LiveContainer "Install LocalDevVPN"](https://livecontainer.github.io/docs/guides/install-localdevvpn)

## License

MIT. See [LICENSE](LICENSE).

The aid authorization protocol and its tools come from [aidserv/aid](https://github.com/aidserv/aid) under the Apache License 2.0. The bundled LocalDevVPN comes from [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync) under that repository's license.
