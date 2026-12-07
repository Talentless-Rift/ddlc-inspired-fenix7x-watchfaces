# DDLC-inspired fēnix 7X watch faces

> **Unofficial fan-made watch faces** inspired by *Doki Doki Literature Club!*.
> This project is not created, affiliated with, sponsored by, or endorsed by
> Team Salvato or Garmin. *Doki Doki Literature Club!* and its associated
> intellectual property belong to their respective rights holders. The code
> and original artwork in this repository are licensed as described under
> [Licensing and assets](#licensing-and-assets). **No official DDLC game
> assets are included.** Fan-work use is described in
> [Team Salvato's IP Guidelines](https://teamsalvato.com/ip-guidelines);
> the official game site is [ddlc.moe](https://ddlc.moe).

Three vibe-coded Connect IQ watch faces for the **Garmin fēnix 7X** (`fenix7x`).
Each shows time, seconds, weekday and date, battery percentage, and daily
steps. Dots drift up-left on wake and freeze in low-power mode; low-power
seconds updates are subject to Garmin's power budget and may pause.

| Download | Face | Behavior |
|---|---|---|
| `PinkDots.prg` | Pink Dots | Pink in both awake and low-power modes |
| `MonoDots.prg` | Mono Dots | Black and white in both modes |
| `DualDots.prg` | Dual Dots | Pink on wake, black and white in low-power mode |

## Compatibility — read before installing

- Targets the **original fēnix 7X (`fenix7x`) only**. Not built or tested for
  the fēnix 7, 7S, or 7X Pro.
- Compiled with Connect IQ SDK 9.3.0, but **not yet verified on physical
  hardware**. Layout fit (e.g. `12:59`), wrist-raise transitions, and
  low-power seconds behavior still need an on-watch check.
- Each release is `v0.x` pre-release while that testing is outstanding.

## Install

1. Download the `.prg` you want from the
   [latest release](https://github.com/Talentless-Rift/ddlc-inspired-fenix7x-watchfaces/releases)
   (or use `builds/` in this repo).
2. Connect the watch by USB and copy the file directly into `GARMIN/APPS`
   on internal storage.
3. Disconnect. Hold **MENU → Watch Face** and select the face.

The three faces have separate app IDs and can coexist. To remove one, delete
its `.prg` from `GARMIN/APPS` over USB.

SHA-256 of the `v0.1.1` builds in `builds/` (and the release assets):

```
PinkDots.prg  B110B6C5CF624ECD4C2E4E3084BC6B0694B203AA4EFAEF7E563A3E847BFC9865
MonoDots.prg  AD2BDA67E17147C3732E9BE4A135CA43ED66DB80C9C738443A38C0860FA13E63
DualDots.prg  40D8E7FB4DF04A6B8AC996352DC95BF95E2F0A792A84CC4F8FAC2080811E5B91
```

## Build

Install Garmin's Connect IQ SDK and the `fenix7x` device definition. In a
variant folder (`pink-dots-watchface/`, `mono-dots-watchface/`, or
`dual-dots-watchface/`), run:

```powershell
$sdk = (Get-Content "$env:APPDATA/Garmin/ConnectIQ/current-sdk.cfg").Trim()
New-Item -ItemType Directory -Force bin | Out-Null
& "$sdk/bin/monkeyc.bat" -f monkey.jungle -d fenix7x -y <path-to-your-developer-key.der> -o bin/WatchFace.prg -r
```

Use your own developer signing key and keep it private — `.gitignore` blocks
`*.der`/`*.key`, and keys must never be committed or uploaded.

## Licensing and assets

| Item | Origin | License / terms |
|---|---|---|
| Monkey C source (`*/source/`, manifests, build scripts) | Original, written for this project (with AI assistance — see below) | [MIT](LICENSE) |
| Launcher icons (`resources/drawables/launcher.png`) | Generated locally for this project (Mono icon is a local black-and-white inversion of the Pink icon) | [MIT](LICENSE) |
| Fonts | Garmin built-in system fonts (`FONT_*`); no font files are bundled | Garmin Connect IQ SDK terms; not redistributed here |
| *Doki Doki Literature Club!* IP | Not included — no sprites, backgrounds, music, logos, or screenshots from the game | Belongs to Team Salvato / respective rights holders; **not licensed by this repository** |
| Garmin / fēnix trademarks | Referenced descriptively only | Garmin's; not licensed by this repository |

The MIT license covers only what is listed as ours above. It grants no rights
in DDLC or Garmin IP. This is a free fan project; it is not sold or offered
as a paid commission.

**AI assistance:** these faces were "vibe-coded" — generated with AI coding
assistance from a visual reference, then compiled and reviewed by the repo
owner before release. No generative-AI output is used as a substitute for
official game assets (none are included).

## Support and contributions

Open an issue with: exact watch model (Settings → System → About), firmware
version, which `.prg` and release, and what you expected vs. what happened
(including whether the problem is in awake or low-power mode).

Contributions must be original work or material you have permission to
license under MIT. Do not add official DDLC/Garmin assets, and never commit
signing keys.
