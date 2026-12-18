<div align="center">

<img src="docs/icon.png" alt="iLoader X" width="120" />

# iLoader X

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

<!-- release:line:start -->
**Version 1.7.4** (2026-12-18) · Bundle ID `com.iamgasgass.iloaderx` · iOS 17.4+ (iOS 27 pairs with itself) · built with Xcode 27.2 / iOS 27.2 SDK
<!-- release:line:end -->

[![Install](https://img.shields.io/badge/Install-iLoader%20X-AC1A32?style=for-the-badge)](https://iamgasgass.github.io/iLoaderX/)
[![Release](https://img.shields.io/github/v/release/iamgasgass/iLoaderX?style=for-the-badge&color=AC1A32)](https://github.com/iamgasgass/iLoaderX/releases/latest)
[![siboot X runs in a-Shell](https://img.shields.io/badge/siboot%20X%20runs%20in-a--Shell-orange?style=for-the-badge)](#with-siboot-x-in-a-shell-or-a-shell-mini-recommended)
[![Platform](https://img.shields.io/badge/platform-iOS-lightgrey?style=for-the-badge&logo=apple)](#install)
[![License](https://img.shields.io/badge/license-SideInstaller%20License-orange?style=for-the-badge)](LICENSE.md)

</div>

<h3 align="center">
<a href="https://altdirect.app/?url=https://iamgasgass.github.io/iLoaderX/iloaderx.json" target="_blank"><img src="https://altdirect.app/assets/png/AltSource_Blue.png" alt="Add iLoader X's AltSource" width="200"></a>
&nbsp;
<a href="https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa" target="_blank"><img src="https://altdirect.app/assets/png/Download_Blue.png" alt="Download iLoaderX.ipa" width="200"></a>
</h3>

<p align="center"><b>iLoader X</b> installs SideStore and LiveContainer on the iPhone itself; <b><a href="https://github.com/iamgasgass/sibootX">siboot X</a></b> installs iLoader X.<br>
No computer: <a href="https://iamgasgass.github.io/iLoaderX/install.html">iamgasgass.github.io/iLoaderX</a></p>

---

iLoader X is a fork of **[SideInstaller by FrizzleM](https://github.com/FrizzleM/SideInstaller)**
(version 2.6.0, commit `bea5f60`; first forked at 2.1.1, `141d7ee`), redistributed in source form under its
[licence](LICENSE.md). It builds on SideInstaller's engine (on-device pairing, provisioning, signing and
installing SideStore, LiveContainer and other IPAs), with every SideInstaller release merged in, and goes
further:

- **Installed with no computer** by [siboot X](https://github.com/iamgasgass/sibootX) on iOS 27, already
  paired: it imports by itself the certificate siboot X signed it with, so the two never revoke each other's.
- **BariStore compatibility**: it reads and writes BariStore's certificates (`.p12`, AES-256 included) and
  pairing files.
- **My apps › App IDs**: each App ID named after the app that holds it, the day it frees up, and how many of a
  free account's 10 are left.
- **A richer Tools › Pairing**, with the iPhone's name, model, iOS and UDID.
- **Appearance**: Black background for OLED screens, its own Liquid Glass and iOS 6 icons, and siboot X's look
  for its tiles.
- **Every string translated** in all languages.

Everything it changes is listed under [What this fork changes](#what-this-fork-changes).

iLoader X is itself a sideloaded app, so something has to install it first. With no computer, on
iOS 27, that is **[siboot X](https://github.com/iamgasgass/sibootX)** (a fork of
[siboot by FrizzleM](https://github.com/FrizzleM/siboot), MIT): one line in
[a-Shell](https://apps.apple.com/app/id1473805438) or [a-Shell mini](https://apps.apple.com/app/id1543537943),
free terminals on the App Store, pairs the iPhone with
itself and installs iLoader X already paired and signing with the same certificate.

siboot X runs in a-Shell on **[BariStore by barismd](https://github.com/barismd/BariStore)** (MIT),
the a-Shell and rootshell engine, as siboot X credits it.

> [!IMPORTANT]
> iLoader X is **not** the official SideInstaller and is not affiliated with FrizzleM.
> For the original app, go to <https://github.com/FrizzleM/SideInstaller>.
> Problems with this fork belong in this repository's issues, not in SideInstaller's.

> [!NOTE]
> Apple removed Open Minis, the app iLoader X was first installed from (with siboot), from the App
> Store, and a current rootshell has turned WebAssembly off. iLoader X goes on in
> [a-Shell or a-Shell mini](https://apps.apple.com/app/id1473805438) with
> [siboot X](#with-siboot-x-in-a-shell-or-a-shell-mini-recommended), the recommended way (or in
> [iSH](#with-siboot-x-in-ish) or [Node.js Lab](#with-siboot-x-in-nodejs-lab)). Still on rootshell 1.0.17 or earlier, or on
> Open Minis? [rootshell (outdated)](#in-rootshell-outdated) ·
> [Open Minis (discontinued)](#in-open-minis-discontinued).

> [!CAUTION]
> **Only install iLoader X from its official sources.**
>
> This project is open source, which means anyone can fork the code, insert a credential stealer that
> uploads your Apple ID and password to their own server, rebuild it, and redistribute it under the same
> name and icon. A malicious fork looks identical to the real app from the outside.
>
> The **only** builds of iLoader X are published here:
> - **Website:** https://iamgasgass.github.io/iLoaderX/ (with the AltStore / SideStore source
>   `https://iamgasgass.github.io/iLoaderX/iloaderx.json`)
> - **Repository:** https://github.com/iamgasgass/iLoaderX (its
>   [releases](https://github.com/iamgasgass/iLoaderX/releases), built in the open by GitHub Actions)
> - **Installer:** [siboot X](https://github.com/iamgasgass/sibootX), whose install lines download from
>   `iamgasgass/sibootX` and nowhere else
>
> Do not install iLoader X from any other site, AltStore source, Telegram channel, Discord server,
> app repo, or mirror, no matter how official it looks. Its [licence](LICENSE.md) lets it be shared in
> source form only, with that licence and its credits.

## Install

**Install page: <https://iamgasgass.github.io/iLoaderX/install.html>** — siboot X in a-Shell or a-Shell mini
(no computer, recommended), iSH or Node.js Lab, and the IPA.

| | |
|---|---|
| siboot X in a-Shell / a-Shell mini (iOS 27+, recommended) | `curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh \| sh` |
| siboot X in iSH (iOS 27+) | `wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh \| sh` |
| siboot X in Node.js Lab (iOS 27+) | [`app.js`](https://github.com/iamgasgass/sibootX/blob/main/nodelab/bin/app.js), saved in Node.js Lab's root folder and run |
| AltStore / SideStore source | `https://iamgasgass.github.io/iLoaderX/iloaderx.json` |
| Latest IPA (unsigned) | <https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa> |

Then turn on [Loopback](#loopback) in [Clash Mi](https://apps.apple.com/app/id6744321968) (Mobile
Data Mode too) or [WireGuard](https://apps.apple.com/app/id1441195209) (or connect LocalDevVPN, where
it's still installed), pair (iOS 27 pairs with itself; iOS 17.4 – 26
imports a pairing file made on a computer), sign in with your Apple ID and install SideStore or
LiveContainer from the Install tab.

## How to use it

Every way without a computer needs **iOS 27 or later, Wi-Fi, Developer Mode on** and your Apple
Account (a free one works), and **Loopback** ([below](#loopback)), now that
[LocalDevVPN](https://apps.apple.com/app/id6755608044) was taken down from the App Store (December
2026): **in Clash Mi**, which hands connections back by itself, as LocalDevVPN did, Mobile Data Mode
(beta) included, or **in WireGuard**, which siboot X (2.8.0 in a-Shell and Node.js Lab, 1.6.0 in iSH)
and iLoader X answer themselves. Where LocalDevVPN is still installed, it works as before.

### With siboot X in a-Shell or a-Shell mini (recommended)

[siboot X](https://github.com/iamgasgass/sibootX) runs in [a-Shell](https://apps.apple.com/app/id1473805438)
or [a-Shell mini](https://apps.apple.com/app/id1543537943), free terminals on the App Store. It pairs
the iPhone with itself, signs iLoader X with your own Apple Account, installs it, and hands it the
pairing file and the certificate it signed it with (`handoff_certificate.p12`, its password beside
it), so iLoader X is paired from its first launch and both sign with one certificate. Pairing and
installing are confirmed on an iPhone in a-Shell (siboot X 2.6.1, December 2026).

1. **Turn on Developer Mode.** Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? It appears once siboot X is waiting to pair, so turn it on then.
2. **Turn on Loopback.** On Wi-Fi, in Clash Mi or WireGuard ([how](#loopback)). siboot X shows how
   when it's off, and saves Loopback.conf from its page.
3. **Run siboot X.** Paste this into a-Shell (or a-Shell mini) and press Return:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh | sh
   ```

   It installs siboot X and opens its page in a-Shell's browser. Tap **Allow** when a-Shell asks for
   the local network.
4. **Pair, the first time only.** Tap **Start pairing**: a Picture in Picture appears, which keeps
   a-Shell running while you're in Settings and shows the code. Open **Settings › Privacy & Security ›
   Developer Mode**, scroll to the bottom, tap **Pair with siboot X**, and enter your passcode and the
   6-digit code. Then go back to a-Shell.
5. **Install iLoader X:** it's the first app on the Install tab. Sign in with your Apple Account
   (siboot X keeps the sign-in Apple gives back, never the password), and the first time trust it in
   **Settings › General › VPN & Device Management**.
6. **Open iLoader X** and sign in with the **same** Apple Account: it imports siboot X's certificate by
   itself and is already paired. Then **Install SideStore** or **Install SideStore + LiveContainer**.

Keep a-Shell open while siboot X works: iOS stops it in the background, unless a Picture in Picture
keeps it running (pairing, and SideStore's certificate). Later, type `sibootx` in a-Shell to open it
again (its **My apps** refreshes what it installed), and `sibootx update` for the newest build. Full
walkthrough: [siboot X's README](https://github.com/iamgasgass/sibootX#how-to-use-it).

### With siboot X in iSH

siboot X also runs in [iSH](https://apps.apple.com/app/id1436902243), a free terminal on the App
Store, the same way. Pairing and installing are confirmed on an iPhone in iSH (siboot X 1.1.1).

1. **Turn on Developer Mode.** Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? It appears once siboot X is waiting to pair, so turn it on then.
2. **Turn on Loopback.** On Wi-Fi, in Clash Mi or WireGuard ([how](#loopback)). siboot X shows
   WireGuard's way when it's off. Clash Mi works in iSH since siboot X 1.6.1.
3. **Location for iSH: Always** (Settings › Privacy & Security › Location Services › iSH, or when iSH
   asks). It keeps siboot X running while you're in Safari and Settings; the location is never kept or
   sent.
4. **Run siboot X.** Paste this into iSH and press Return:

   ```sh
   wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh | sh
   ```

   Press Return at the checklist, tap **Allow** when iSH asks for the local network, then tap **Tap
   here to open siboot X**: its page opens in Safari.
5. **Pair, the first time only.** Tap **Start pairing**, open **Settings › Privacy & Security ›
   Developer Mode**, scroll to the bottom, tap **Pair with siboot X**, and enter your passcode and the
   6-digit code siboot X shows. Then go back to Safari. Where it doesn't show, **Import pairing file**
   on the same popup still works.
6. **Install iLoader X:** it's the first app on the Install tab. Sign in with your Apple Account
   (siboot X keeps the sign-in Apple gives back, never the password), and the first time trust it in
   **Settings › General › VPN & Device Management**.
7. **Open iLoader X** and sign in with the **same** Apple Account: it imports siboot X's certificate by
   itself and is already paired. Then **Install SideStore** or **Install SideStore + LiveContainer**.

Later, type `sibootx` in iSH to open it again (its **My apps** refreshes what it installed), and
`sibootx update` for the newest build. Full walkthrough: [siboot X's README](https://github.com/iamgasgass/sibootX#how-to-use-it).

### With siboot X in Node.js Lab

siboot X also runs in [Node.js Lab](https://apps.apple.com/app/id1550710789), free on the App Store:
the a-Shell version written again in JavaScript, with the same page and tools. Confirmed working on
an iPhone (siboot X 2.6.1, December 2026).

1. **Developer Mode** on, and **Loopback** on in Clash Mi or WireGuard, on Wi-Fi ([how](#loopback)).
2. **Save [`app.js`](https://github.com/iamgasgass/sibootX/blob/main/nodelab/bin/app.js)** in Node.js
   Lab's root folder: the Files app's On My iPhone › Node.js Lab › root, the **Local** tab in Node.js
   Lab.
3. **Run it.** Open `app.js` in Node.js Lab and run it (▶). The first time, it downloads siboot X (one
   file, `sibootx.js`, checked against its SHA-256 before it runs) and starts it. Tap **Allow** when
   Node.js Lab asks for the local network.
4. **Open the page.** Tap Node.js Lab's browser (🌐) within 10 minutes: siboot X's page opens.
5. **Pair, install and open iLoader X** as in a-Shell, from step 4: a Picture in Picture keeps Node.js
   Lab running while you pair in Settings.

Keep Node.js Lab open while siboot X works. Later, run `app.js` again; About › **Check for updates**
gets the newest build. Full walkthrough: [siboot X for Node.js Lab](https://github.com/iamgasgass/sibootX/tree/main/nodelab#readme).

### In rootshell (outdated)

A current rootshell has WebAssembly turned off, so this works only in **rootshell 1.0.17 or earlier**.
There, **siboot X for rootshell** ([`rootshell/`](https://github.com/iamgasgass/sibootX/tree/main/rootshell#readme), on
[BariStore](https://github.com/barismd/BariStore)'s engine by barismd, MIT) installs iLoader X paired and with its
certificate:

1. Developer Mode on, LocalDevVPN connected on Wi-Fi.
2. In rootshell's Settings › General, turn on **Location Diary Mode** and **Terminal Notifications**;
   in Settings › Terminal, **Open Links from Programs**. **Allow** Local Network when rootshell asks
   (without it pairing fails with "no route").
3. Paste this into rootshell and press Return; siboot X's page opens in Safari, where you pair
   (**Start pairing**, then **Pair with siboot X** in Settings › Developer Mode), sign in and install
   **iLoader X**, the first app on the Install tab:

   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/rootshell/install.sh)"
   ```

4. **Open iLoader X** and sign in with the same Apple Account: it is already paired and imports the
   certificate.

| Command | |
|---|---|
| `sibootx` | Opens siboot X in Safari. |
| `sibootx update` | Updates siboot X for rootshell. |
| `sibootx log` | Prints the log, to share when something goes wrong. |

More: [siboot X for rootshell](https://github.com/iamgasgass/sibootX/tree/main/rootshell#readme).

### In Open Minis (discontinued)

Apple removed [Open Minis](https://apps.apple.com/app/id6759188481) from the App Store. Where it's still
installed (1.16 or later), with LocalDevVPN connected, in its Shell Terminal:

```sh
wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/minis/install.sh | sh
```

siboot X pairs, signs and installs iLoader X, and hands it the pairing and the certificate, as above.

### Loopback

iLoader X and siboot X reach the iPhone through a VPN that hands its connections to 10.7.0.1 back to
it, so the iPhone takes them as a computer's. LocalDevVPN did that until it was taken down from the
App Store (December 2026); where it's still installed, it works as before. Otherwise use Loopback in
**Clash Mi** or in **WireGuard**, both free on the App Store. Setup page, in English and Italian:
[iamgasgass.github.io/iLoaderX/loopback.html](https://iamgasgass.github.io/iLoaderX/loopback.html).

| | Clash Mi | WireGuard |
|---|---|---|
| Hands connections back | by itself, as LocalDevVPN did | through iLoader X or siboot X, while they run |
| Mobile Data Mode (beta) | yes: it keeps going in Airplane Mode | no: it stops in Airplane Mode, so join Wi-Fi |
| iLoader X | yes | yes |
| siboot X in a-Shell, a-Shell mini, Node.js Lab | yes | yes |
| siboot X in iSH | yes, since 1.6.1 | yes |

#### In Clash Mi

[Clash Mi](https://apps.apple.com/app/id6744321968) (mihomo) takes the profile
[`Loopback.yaml`](https://iamgasgass.github.io/iLoaderX/Loopback.yaml) (`site/Loopback.yaml`):

- On the iPhone, open the [Loopback page](https://iamgasgass.github.io/iLoaderX/loopback.html#clashmi)
  and tap **Add to Clash Mi** (`clashmi://install-config?url=https%3A%2F%2Fiamgasgass.github.io%2FiLoaderX%2FLoopback.yaml&name=Loopback&overwrite=false`), then **Add**. Or, in Clash Mi, **+** › **Add Profile Link**
  with `https://iamgasgass.github.io/iLoaderX/Loopback.yaml`.
- Choose **Loopback** in Clash Mi and **Connect**. iLoader X and siboot X needn't stay open.
- As LocalDevVPN did, only 10.7.x.x goes into the VPN, with the default route left out of it: its
  tunnel is 10.7.1.1, LocalDevVPN's address (so iLoader X names it LocalDevVPN), and mihomo's
  `loopback-address` hands every connection for 10.7.0.1 back to the iPhone. No proxy: the rest of
  the internet goes on as without a VPN. The routes are written both as `route-address` and as
  `inet4-route-address`, which is what Clash Mi applies on iOS; with only the first, it took the
  default route, so the iPhone looked like a full-tunnel VPN in Airplane Mode (confirmed on an iPhone,
  December 2026).
- **Mobile Data Mode (beta)** works through it, in iLoader X and in siboot X in a-Shell, Node.js Lab
  and iSH (1.7.0): Clash Mi keeps going in Airplane Mode.
- In a Shortcut, **Set VPN** connects **Clash Mi**.

#### In WireGuard

WireGuard can't hand packets back by itself, so iLoader X answers it, as its WireGuard server at
127.0.0.1:51820, the way SideStore's em_proxy does, and so does siboot X (siboot 2.3.0's Loopback:
siboot X 2.8.0 in a-Shell and Node.js Lab, 1.6.0 in iSH). That means:

- Get [WireGuard](https://apps.apple.com/app/id1441195209) (free, App Store), download
  [Loopback.conf](https://iamgasgass.github.io/iLoaderX/loopback.html#wireguard), then in WireGuard tap **+** ›
  **Create from file or archive**, pick it and turn Loopback on. iLoader X's Settings › Loopback
  shares the same file, and so does siboot X's Turn on Loopback (**Save Loopback.conf**).
- It works only while iLoader X or siboot X runs. SideStore can answer the same tunnel: in its
  settings, turn on **EMProxy (WireGuard) Server**.
- One app at a time holds the port: while SideStore, iLoader X or siboot X's terminal holds it in
  the background, the others say to close it.
- WireGuard stops in Airplane Mode, so Mobile Data Mode needs Clash Mi (or LocalDevVPN).

iOS connects one VPN at a time: Clash Mi or WireGuard's Loopback, not both.

### Already sideloading

Add the source `https://iamgasgass.github.io/iLoaderX/iloaderx.json` to SideStore or AltStore, or install
[`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.ipa) in
LiveContainer or Sideloadly, or [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/latest/download/iLoaderX.tipa)
with TrollStore.

Already using BariStore? It installs iLoader X too, from `https://iamgasgass.github.io/iLoaderX/iloaderx.json`
(it checks each IPA's SHA-256). Then in BariStore, Options › Apple ID › Certificates › **Export
BariStore's certificate (.p12)**, open it in iLoader X (or Tools › Certificates › **Import a certificate
(.p12)**) and type the password BariStore shows; the other way round, iLoader X's **Export for
BariStore** writes the AES-256 `.p12` BariStore imports. BariStore's Options › Pairing › **Export
pairing file** opens in iLoader X too.

| | Works? |
|---|---|
| iOS 27+ in a-Shell or a-Shell mini with siboot X | ✅ Recommended: pairing and installing confirmed on an iPhone |
| iOS 27+ in iSH with siboot X | ✅ Yes: pairing and installing confirmed on an iPhone |
| iOS 27+ in Node.js Lab with siboot X | ✅ Yes: confirmed on an iPhone |
| iOS 27+ in rootshell 1.0.17 or earlier | ⚠️ Outdated: siboot X |
| iOS 27+ in a current rootshell | ❌ No: rootshell turned WebAssembly off |
| iOS 27+ in Open Minis 1.16+ | ⚠️ Discontinued: works only where it is still installed |
| iOS 17.4 – 26 | Install the IPA another way (SideStore, AltStore, LiveContainer, TrollStore); pair with a pairing file made on a computer |

## The icon

Drawn from scratch for iLoader X: a garnet rounded “L” with a download arrow landing on
a tray in the notch. Two looks, each with every appearance iOS asks for; the app's tool
tiles (Apps, My apps, Certificates, Downloads, Entitlements, Location, Pairing, Side by
Side, JIT, Sources, and the custom IPA tile) are drawn in the same glass design
(`tools/icon/tools.mjs`), and the whole app is garnet (`ios-app/Theme.swift`, `AccentColor`).
Every app in the app's lists has its icon: iLoader X, SideStore, LiveContainer, AltStore and
Madeira their own, anything else the custom IPA tile.

**Settings › Icons** switches every tile inside the app to **siboot X**'s look: white glyphs on a
garnet pattern, SideInstaller's original art with its blue turned garnet as siboot X draws it
(`tools/icon/siboot-art/`), and the tiles it never had drawn the same way (`tools/icon/siboot.mjs`).

<img src="docs/icon-variants.png" alt="iLoader X icon variants" width="100%" />

| | Where | Variants |
|---|---|---|
| **Liquid Glass** (primary) | `ios-app/Assets.xcassets/AppIcon.appiconset` | the same artwork as the in-app logo (`AppLogo`): Default, Dark (the in-app dark tile) and Tinted, at every iPhone, iPad, CarPlay and App Store size; iOS 26 derives Clear from it |
| **iOS 6** (alternate) | `ios-app/Assets.xcassets/AppIcon-iOS6.appiconset` | linen backdrop, beveled garnet gel “L”, embossed gunmetal arrow, the gloss arc baked in; every size, plus Dark (chrome arrow on charcoal) and Tinted |

Switch between them in **Settings › App Icon**. The artwork is generated from
code, so it can be regenerated at any size:

```sh
node tools/icon/render.mjs build/icon        # masters + Icon Composer layers + preview sheet (Playwright/Chromium)
python3 tools/icon/build_assets.py build/icon # asset catalog sets (icons, logo, tool tiles), docs/
```

## Building

iLoader X builds with **Xcode 27.2 and the iOS 27.2 SDK**, with Rust (`aarch64-apple-ios`) and `xcodegen`:

```sh
scripts/build-ipa.sh     # → build/iLoaderX.ipa, unsigned
```

On GitHub, `.github/workflows/build.yml` (modelled on Henge X's `build-ipa.yml`) runs on
GitHub's **`xcode-27`** image (macOS 27):

| Trigger | What it does |
|---|---|
| push to `main` or `claude/**` | builds `iLoaderX.ipa` and `iLoaderX.tipa` (TrollStore, ad hoc signed), kept as artifacts |
| push of a tag `v1.0.0` | the same, plus release `v1.0.0` with both files, the AltStore/SideStore source and this README (version line, Releases › Latest: `scripts/update_readme.py`) updated and the install page redeployed |
| Actions › Build IPA › Run workflow | the same from the branch you pick; tick **release** (with a version and notes) to publish |

The Xcode step lists every Xcode on the runner, picks 27.2 and fails if the iOS SDK isn't 27.2;
the repository variables `ILOADERX_XCODE` and `ILOADERX_IOS_SDK` change them (e.g. to a newer
27.x when GitHub adds it). `checks.yml` (Rust tests, simulator build, translations) runs on the same
image; `pages.yml` publishes `site/` to GitHub Pages (Settings › Pages › Source: **GitHub Actions**).

## What this fork changes

Compared with SideInstaller 2.6.0 (`bea5f60`), as its licence asks:

- **Name**: “iLoader X” everywhere the app shows its name, in all ten languages
  (product/target `iLoaderX`, `iLoaderXTests`, `iLoaderXLiveActivity`; the
  pairing name in Settings › Developer Mode and the certificate's machine name
  are “iLoader X”).
- **Identifiers**: bundle ID `com.iamgasgass.iloaderx` (Live Activity
  `.LiveActivity`, tests `.tests`); URL scheme `iloaderx://`; document types
  `com.iamgasgass.iloaderx.ipa` / `.mobiledevicepairing`, plus `.plist` pairing files and
  `.p12` / `.pfx` certificates; keychain service `com.iamgasgass.iloaderx.appleID`. It installs
  beside SideInstaller and shares nothing with it.
- **Icon and look**: new artwork, Liquid Glass primary and iOS 6 alternate (above), the
  in-app logo, the tool tiles, a Settings › App Icon picker (`ios-app/AppIconPicker.swift`)
  and a garnet theme and accent colour throughout.
- **Links**: update banner, Side by Side, problem reports, source-code link and
  terms use `iamgasgass/iLoaderX` and its install page, not FrizzleM's; the official-source
  check points to iamgasgass.github.io/iLoaderX instead of sideinstaller.net.
- **About**: links this fork's source; Support the project opens PayPal.me/iamgasgass (no
  Discord or crypto wallets). Credits, as SideInstaller's licence asks: “Based on
  SideInstaller by FrizzleM” under Links, FrizzleM in Special thanks, SideInstaller first under
  Built with. BariStore by barismd is credited only for siboot X, as siboot X credits it: the
  a-Shell and rootshell engine siboot X installs iLoader X with (Links, Special thanks, Built
  with); in all ten languages.
- **Install site and source**: `site/` replaces sideinstaller.net and `frizzlem.json`:
  Overview (`index.html`, with the app's Install and My apps screens drawn in CSS), Install
  (`install.html`: laid out as sideinstaller.net's install guide, with siboot X in a-Shell, iSH and Node.js Lab,
  the terms to accept first, a QR code on a computer, and the Shortcuts), Help (`help.html`: revoked certificates, BariStore,
  siboot X, Open Minis, LocalDevVPN…), Loopback (`loopback.html`: Loopback.yaml for Clash Mi, Mobile Data Mode included, and Loopback.conf for WireGuard), Terms, in English and Italian, dark garnet like the app; the source
  `iloaderx.json` carries each IPA's SHA-256.
- **SideInstaller 2.2.0** (JIT, Sources, Shortcuts, ARMSX3 pairing, a current Mac for
  sign-in) merged in with all of the above kept: its default source is iLoader X's
  (`site/iloaderx.json`), its links are `iloaderx://`, and its JIT and Sources tiles are
  redrawn in the garnet glass design.
- **SideInstaller 2.3.0** (Mobile Data Mode (beta) through Airplane Mode, release notes in
  About, StikDebug parity for iOS 27.2 with cryptex DDI, KML routes in Location) merged in the
  same way: the new text says iLoader X in all ten languages, and About › Release notes reads
  this repository's releases.
- **SideInstaller 2.4.0** (a **My apps** tab between Install and Tools: the apps iLoader X installed,
  their days left, Refresh on each and Refresh all) merged in the same way, its text saying
  iLoader X in all ten languages.
- **SideInstaller 2.4.1** (Apple IDs with capital letters, every custom IPA kept, the device IP kept,
  iLoader X in My apps after installing itself) merged in the same way.
- **SideInstaller 2.4.2** (SideStore's certificate opens when its password is wrong, Import on
  Pairing, the certificate iLoader X itself is signed with is marked before a revoke, disk image
  mirrors on raw.githubusercontent.com and jsDelivr, IPAs with setuid or read-only files extract)
  merged in the same way, its text saying iLoader X in all ten languages.
- **SideInstaller 2.5.0** (Loopback in WireGuard, now that LocalDevVPN is gone: iLoader X is the
  WireGuard server at 127.0.0.1:51820 for Loopback.conf and SideStore.conf, Settings › Loopback shares
  the tunnel, and every check and message names Loopback) merged in the same way: its text says
  iLoader X and siboot X in all ten languages, and its Loopback links open
  iamgasgass.github.io/iLoaderX/loopback.html (`site/loopback.html`).
- **SideInstaller 2.6.0** (**Customize** before signing: a custom IPA's name, icon, identifier,
  tweaks from a `.deb`, `.dylib` or `.framework` with ElleKit for Substrate, entitlements, and the
  builds' own under Install › Advanced and in Side by Side; iLoader's second anisette server
  ani2.iloader.app; a text code Apple sent to another number; Wi-Fi on any `en` interface) merged in
  the same way, its text saying iLoader X in all ten languages. What 2.6.0 took from iLoader X
  (the certificate siboot X hands over, JIT following LiveContainer's relaunch, StikDebug's keep-alive
  for a debug session) stays iLoader X's own code, with 2.6.0's two refinements: a relaunch quit
  while it was looked for is ended, and no message once JIT is being quit.
- **Tools › Pairing**, as siboot X's This iPhone: the Pairing file card shows name, model, iOS and
  UDID, from lockdown at the last connection (kept between launches), then Generate, Import and Export. **My apps › App IDs**,
  as siboot X's (after BariStore 1.3.4's): the team's App IDs soonest to expire first, each named
  after the app that holds it (an extension under its app), "Not on this iPhone" when none does, the
  day it frees up and how many of a free Apple ID's 10 are left; Reload, and Capabilities opens
  Tools › Entitlements (`ios-app/AppIDsView.swift`, its expiry from `rust-core/src/entitlements.rs`).
- **Settings › Appearance**, as siboot X's: System, Light or Dark, and **Black background** (dark
  mode on pure black, for OLED screens). The light look is iLoader X's garnet on a pale rose page,
  with siboot X's colours (`ios-app/Appearance.swift`, `Theme`).
- **siboot X's certificate**: siboot X hands iLoader X the certificate it signed it with (a
  `.p12`, its password in a file beside it and in the preferences); the app imports it once signed
  in (`CertManager.importHandedOverCertificate`, trying each password, since iOS can hand back a
  cached one), so the two never revoke each other's.
- **iLoader X for rootshell removed**: the `rootshell/` fork of BariStore, its CI jobs,
  `iloaderx.wasm` and `site/install.sh` are gone (a current rootshell has WebAssembly off). In
  rootshell 1.0.17 or earlier, siboot X for rootshell installs iLoader X instead.
- **BariStore compatibility**: Certificates › **Import a certificate (.p12)** (and `.p12` files
  opened in the app) to sign with BariStore's certificate; **Export for BariStore** writes the
  PBES2/AES-256 archive it imports (`p12::ArchiveFormat::Modern`, `si_cert_export_format`);
  `.plist` pairing files (BariStore's export) open in the app. Tests:
  `reads_a_baristore_export_with_its_password` (an archive made with BariStore's own `pkcs12`)
  and `exports_a_modern_archive_for_baristore`.
- **Tools › Devices** (1.7.4, as siboot X's): one iLoader X, several iPhones. Pair another
  iPhone on the same Wi-Fi once, from its Settings › Privacy & Security › Developer Mode (remote
  pairing, with a PIN), and select it: the Install tab, My apps, Sideloaded apps, Profiles and the
  Tools then work on it over Wi-Fi, without Loopback. Its pairing is kept per UDID
  (`Application Support/Devices/<UDID>/pairing.plist`, the list in `devices.json`); when its address
  changes iLoader X finds it again on the Wi-Fi by its `_remotepairing._tcp` service's authTag
  (SipHash-2-4 keyed with the altIRK it sent as it paired, over the service's identifier, which is
  opaque: as idevice and pymobiledevice3 recognize a paired device), or you type it (Settings ›
  Wi-Fi › ⓘ on it). My apps
  and its days left are kept per iPhone. JIT works on the selected iPhone too, judged by its own
  model and iOS. On a Wi-Fi that drops multicast, **Pair at an address** sends “Pair with
  iLoader X” straight to the other iPhone's address, and a typed or last known address is asked
  directly which pairing service it has (whose, and on which port), as siboot X does. Lockdown
  pairing is never made for another iPhone (`ios-app/DevicesView.swift`, `DeviceTargets.swift`,
  `UnicastMDNS.swift`, `InstalledAppsLedger.swift`). The page is laid out as siboot X's: **This
  iPhone** and **Other devices** tabs; this iPhone's card (model, iOS, UDID, reached through
  Loopback, Export pairing file) with the apps iLoader X installed on it; each other iPhone's card
  with its address, pairing, last connection, its apps and days left, Use this iPhone / Export
  pairing file / Pair again, Address… and Forget; **On this Wi-Fi** lists what Look on this Wi-Fi
  found, known iPhones to use and unpaired ones to pair.
- **Importing a pairing file** (1.7.4, siboot 2.4.0's rules, as siboot X's): imported
  while another iPhone is selected, it becomes that iPhone's remote pairing (`public_key`,
  `private_key`, `identifier`, `alt_irk`); a lockdown-only file is refused for it, since it works
  for this iPhone alone, through Loopback. A file this iPhone refuses (the remote pairing's
  verification, or lockdown's `InvalidHostID`) is dropped rather than kept failing: below iOS 27
  Import pairing file shows again with what went wrong, from iOS 27 iLoader X pairs with itself in
  its place (`Engine.adoptPairingFile(_:kind:name:for:)`, `pairingFileRefused`,
  `dropImportedPairing`).
- **Tools › Profiles** (1.7.4): every provisioning profile on the iPhone with the apps it
  covers; Remove the unneeded takes away the expired ones, those no app uses and those a newer one
  replaced, and each app keeps the profile it opens with (`ios-app/ProfilesView.swift`,
  `ProfileRows.swift`).
- **Increased Memory Limit** (1.7.4, checked against GetMoreRam): asked for with the other
  capabilities in one PATCH, and judged by what the new provisioning profile actually grants
  (`rust-core/src/sideloader.rs`, `entitlements.rs`).
- **Install links to LiveContainer** (1.7.4): `iloaderx://install?url=…&lc=1`
  (as `sibootx install <url> --lc`) asks, then opens the IPA in LiveContainer, unsigned; extensions'
  minimum iOS is lowered with the app's under Customize; Pair in Settings has **Import pairing file**
  for when “Pair with iLoader X” doesn't show.
- **Customize a custom IPA as SideStore** (1.7.4): Install › Advanced › **Customize
  *app*** opens the sheet on the imported IPA, with **Save**, as it does for SideStore; Install
  then signs with the saved choices without the sheet in between (`Engine.customizeSelectedBuild`,
  `IPACustomizationStore.forInstall(of:)`). An `iloaderx://install` link still shows it first.
- **1.7.4 confirmed on an iPhone** (18 December 2026): Tools › Devices, Pair another iPhone and Pair
  at an address, Look on this Wi-Fi, importing a pairing file, Tools › Profiles, Increased Memory Limit,
  install links to LiveContainer and Customize for a custom IPA all work.
- **How to use it**: siboot X in a-Shell or a-Shell mini first (recommended), then iSH and Node.js Lab; rootshell (WebAssembly is off
  in a current one) and Open Minis (gone from the App Store) for where they still run.
- **Removed** what only the official SideInstaller publishes: the
  sideinstaller.net pages, the AltSource (`frizzlem.json`), the DNS profile, and
  the release/signing/Pages workflows. Added `build.yml`, `checks.yml`, `pages.yml` and
  `scripts/update_source.py`.
- **Translations**: every string the app shows is translated in all nine languages (the Turkish
  gaps SideInstaller leaves are filled).
- Internal names that never show (the Rust core, `SideInstallerFFI`, Swift type
  names) are unchanged, so upstream changes merge cleanly.

## Releases

<!-- release:latest:start -->
### Latest: iLoader X 1.7.4 (2026-12-18)

**Other iPhones on the same Wi-Fi, Profiles and more** (from siboot X)

- **Tools › Devices**: pair another iPhone on the same Wi-Fi once (Pair another iPhone, or Pair at an address), select it, and Install, My apps, Sideloaded apps, Profiles, the Tools and JIT work on it over Wi-Fi. Look on this Wi-Fi finds a paired iPhone again by its RemotePairing service when its address changes. Laid out as siboot X: This iPhone and Other devices.
- **Import pairing file** in Tools › Pairing and in Pair, with siboot 2.4.0's rules: for another iPhone it keeps its remote pairing; a file the iPhone refuses is dropped instead of failing again.
- **Tools › Profiles**: every provisioning profile with the apps it covers; Remove the unneeded takes away expired, unused and replaced ones.
- **Increased Memory Limit** asked for in one request and judged by what the new profile grants (as GetMoreRam).
- **Install links to LiveContainer**: `iloaderx://install?url=…&lc=1`, as `sibootx install <url> --lc`.
- **Customize a custom IPA** from Install › Advanced, with Save, as for SideStore.
- New strings translated in all nine languages.

Confirmed working on an iPhone.

| File | |
|---|---|
| [`iLoaderX.ipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.7.4/iLoaderX.ipa) | SideStore, AltStore, LiveContainer, Sideloadly · 19.7 MB · SHA-256 `bc283c5c4fe074616add2367fa63731050e395c2ecbb2644d441b87444bdc018` |
| [`iLoaderX.tipa`](https://github.com/iamgasgass/iLoaderX/releases/download/v1.7.4/iLoaderX.tipa) | TrollStore |

Release page: <https://github.com/iamgasgass/iLoaderX/releases/tag/v1.7.4>
<!-- release:latest:end -->

Each release has `iLoaderX.ipa` and `iLoaderX.tipa`:
<https://github.com/iamgasgass/iLoaderX/releases>.

## Licence

[SideInstaller License](LICENSE.md), © 2026 FrizzleM: non-commercial; source
redistribution with this licence, attribution and the changes listed above. iLoader X
is not sold or monetized in any way.
