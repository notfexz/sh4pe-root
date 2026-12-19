# Sh4pe

**Sh4pe** is an ASCII-styled Android root exploit app, forked from ReLapse.
Package: `root.sh4pe.exploit` — it installs beside the original app.

Site: https://notfexz.github.io/sh4pe-root/

## Download

- `Sh4pe.apk` — signed, zipaligned, arm64-v8a, Android 7.0+ (minSdk 24)
- `docs/Sh4pe.apk` — same APK, served by the GitHub Pages site

## Features

- **ASCII UI** — monospace terminal look everywhere, animated ASCII logo.
- **Custom boot screens** — rotating ASCII VR with `Sh4pe Exploit` below it,
  Logo Storm, Matrix Terminal, and Magdisk (Magisk) boot screen.
- **Rainbow Power Indicator** — preinstalled and ON by default.
- **21 preinstalled mods** — Matrix rain, CRT scanlines, glitch FX, sparkles,
  neon borders, typewriter console, ASCII spinners, logo sweep, turbo
  animations, Magdisk boot screen, auto root check, Zygisk loader, Magisk
  DenyList, OTA blocker, stay awake, fixed performance, SELinux permissive,
  thermal override, wireless ADB keepalive, and more.
- **Boot with Magdisk** — sets `relapse.boot_root` and `relapse.soft_reboot`,
  then starts `RootService` with the ROOT action.
- **Root Terminal** — in-app `sh` shell as root via `/data/local/tmp/su`,
  with scrollable output, quick command buttons, and one-shot fallback.
- **Root Check / Info** — `su`, Magisk socket, boot marker, device, kernel.
- **Animation Lab** — toggle effects live, cycle speed, preview boot screens.

## Install steps

1. Download `Sh4pe.apk` and allow install from unknown sources.
2. Open **Sh4pe**. Tap the boot screen or wait for it to finish.
3. Press **RUN EXPLOIT ENGINE** and pair wireless ADB as the engine asks.
4. Use **MODS MENU** → **APPLY SYSTEM MODS (ROOT)** for system mods.
5. Use **ROOT TERMINAL (SH)** for root commands.
6. Use **BOOT WITH MAGISK / OPTIONS** to arm Magdisk boot.

Only use this on devices you own.

## Project layout

- `_java/root/sh4pe/exploit/` — new ASCII front-end Java sources
  (`Sh4peActivity`, `BootScreenView`, `AsciiLogoView`, `RainbowPowerView`,
  `MatrixRainView`, `OverlayFxView`, `AsciiBoxDrawable`, `AsciiArt`).
- `_dec/` — apktool-decoded working tree (manifest, smali, assets, native lib).
- `docs/` — GitHub Pages site (`index.html`, `cursor.svg`, `Sh4pe.apk`).
- `rasplapse.apk` — original unmodified ReLapse APK (build input).
- `Sh4pe.apk` — final signed rebuild.

## Build

The new Java sources are compiled to `classes2.dex` (multidex, minSdk 24),
packed with the apktool build, then zipaligned and signed.

```bash
AJ=path/to/android-34/android.jar
BT=path/to/build-tools/37.0.0
rm -rf _classes _dex _out && mkdir -p _classes _dex _out
javac -Xlint:-options -source 8 -target 8 -bootclasspath "$AJ" -classpath "$AJ" \
  -d _classes $(find _java -name '*.java')
"$BT/d8" --min-api 24 --lib "$AJ" --output _dex $(find _classes -name '*.class')
java -jar apktool.jar b _dec -o _out/Sh4pe-unsigned.apk
mv _dex/classes.dex _dex/classes2.dex
cp _out/Sh4pe-unsigned.apk _out/Sh4pe-packed.apk
(cd _dex && zip -q -j ../_out/Sh4pe-packed.apk classes2.dex)
"$BT/zipalign" -f -p 4 _out/Sh4pe-packed.apk _out/Sh4pe-aligned.apk
"$BT/apksigner" sign --ks sh4pe.keystore --ks-pass pass:sh4pe123 \
  --key-pass pass:sh4pe123 --out Sh4pe.apk _out/Sh4pe-aligned.apk
```

The signing keystore is not committed.

## Notes

- The original engine (`dev.verlari.relapse.MainActivity`, `RootService`,
  `BootReceiver`, `RunGuard`), `assets/one.sh`, and `libadb.so` are kept.
  The engine's SHA-256 check for `assets/one.sh` is unchanged.
- ReLapse strings in smali were rebranded to Sh4pe; internal broadcast actions
  were kept the same.
- The app was built and verified with `apksigner`, but not run on a real
  Android device or emulator.
