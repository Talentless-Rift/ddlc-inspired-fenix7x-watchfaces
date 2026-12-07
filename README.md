# DDLC-inspired fēnix 7X watch faces

Three vibe-coded, Doki Doki Literature Club-inspired Connect IQ watch faces for the **Garmin fēnix 7X** (`fenix7x`). This is unofficial fan work, not affiliated with or endorsed by Team Salvato or Garmin. No DDLC game assets are included.

- **Pink Dots** — pink in both power modes.
- **Mono Dots** — black and white in both power modes.
- **Dual Dots** — pink on wake, black and white in low-power mode.

Each shows the time, seconds, weekday and date, battery percentage, and daily steps. Dots drift on wake and freeze in low-power mode. Low-power seconds are subject to the device's power budget.

## Install

Download the `.prg` files from the [latest release](../../releases) or the `builds` folder. Connect your watch by USB and copy the desired files directly into `GARMIN/APPS` on internal storage. Disconnect, hold **MENU**, choose **Watch Face**, and select the face. The three have separate IDs and can coexist.

**Compatibility:** Builds target the original fēnix 7X (`fenix7x`) only, not the 7, 7S, or 7X Pro. They have compiled but have not been verified on physical hardware. Check layout, wrist-raise transitions, and low-power seconds on your watch.

## Build

Install Garmin's Connect IQ SDK and the `fenix7x` device definition. In a variant folder, run:

```powershell
$sdk = (Get-Content "$env:APPDATA/Garmin/ConnectIQ/current-sdk.cfg").Trim()
New-Item -ItemType Directory -Force bin | Out-Null
& "$sdk/bin/monkeyc.bat" -f monkey.jungle -d fenix7x -y <path-to-your-developer-key.der> -o bin/WatchFace.prg -r
```

Use your own developer signing key and keep it private. The builds in this repository were compiled with Connect IQ SDK 9.3.0.
