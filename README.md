# RetroLauncher — Flutter Game Launcher

A sample Android handheld game launcher inspired by ES-DE, built entirely in Flutter.

---

## 🗂️ Project Structure

```
lib/
├── main.dart                    ← App entry point
├── theme/
│   └── app_theme.dart           ← Dark neon theme (colors, typography, shadows)
├── models/
│   └── game_system.dart         ← GameSystem + Game data classes
├── data/
│   └── systems_data.dart        ← Pre-configured list of 10 consoles
├── services/
│   ├── rom_scanner.dart         ← Scans /sdcard/ROMs for game files
│   └── game_launcher.dart       ← Fires Android intents to open emulators
├── widgets/
│   ├── system_card.dart         ← Animated card for the systems grid
│   └── game_tile.dart           ← Game row with boxart, rating, favorite star
└── screens/
    ├── home_screen.dart         ← Systems grid + tab navigation
    ├── game_list_screen.dart    ← ROM list with search + filter
    └── settings_screen.dart     ← ROM paths, scraper, display options
```

---

## 🚀 Setup

### 1. Install Flutter
https://docs.flutter.dev/get-started/install

### 2. Clone & install deps
```bash
flutter pub get
```

### 3. Run on device
```bash
flutter run --release
```
> **Important:** Always test on a real Android device, not the emulator, since ROM scanning and emulator launching require real hardware.

---

## 📦 Key Dependencies

| Package | Purpose |
|---|---|
| `android_intent_plus` | Launch emulator apps with ROM path |
| `path_provider` | Locate `/sdcard` and storage paths |
| `permission_handler` | Request storage permissions at runtime |
| `hive_flutter` | Cache game library locally |
| `cached_network_image` | Cache scraped boxart from the web |
| `dio` | HTTP client for scraper APIs |

---

## 📁 ROM Folder Layout

Place your ROMs in:
```
/sdcard/ROMs/
├── NES/          → .nes .zip .7z
├── SNES/         → .sfc .smc .zip .7z
├── GBA/          → .gba .zip .7z
├── GBC/          → .gbc .gb .zip .7z
├── N64/          → .z64 .n64 .v64 .zip .7z
├── NDS/          → .nds .zip .7z
├── PSX/          → .bin .cue .iso .img .pbp
├── PSP/          → .iso .cso .pbp
├── Genesis/      → .md .gen .smd .zip .7z
└── MAME/         → .zip .7z
```

---

## 🎮 Supported Emulators

| System | Emulator | Package Name |
|---|---|---|
| NES / SNES / N64 / Genesis | RetroArch | `com.retroarch` |
| GBA / GBC | My OldBoy / GBA.emu | `com.explusalpha.GbcEmu` |
| NDS | DraStic | `com.drastic.app.drastic` |
| PS1 | ePSXe | `com.epsxe.ePSXe` |
| PSP | PPSSPP | `org.ppsspp.ppsspp` |

---

## 🏠 Set as Home Launcher

To make this app replace the Android home screen, uncomment these lines in `AndroidManifest.xml`:

```xml
<intent-filter>
    <action android:name="android.intent.action.MAIN" />
    <category android:name="android.intent.category.HOME" />
    <category android:name="android.intent.category.DEFAULT" />
</intent-filter>
```

Android will prompt the user to choose a default launcher the next time they press the Home button.

---

## 🔮 Next Steps to Extend

- [ ] **Boxart scraping** — connect to ScreenScraper or IGDB API in `rom_scanner.dart`
- [ ] **Gamepad navigation** — add `gamepads` package, map D-pad to `FocusNode` navigation
- [ ] **Per-game launch configs** — write RetroArch `.cfg` files before launching
- [ ] **Themes** — add multiple color themes switchable in Settings
- [ ] **Collections** — user-defined playlists/collections
- [ ] **Cloud sync** — back up favorites & play history to a cloud service
