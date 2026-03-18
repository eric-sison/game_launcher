// lib/services/game_launcher.dart
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import '../models/game_system.dart';
import '../data/systems_data.dart';

class GameLauncherService {
  /// Launch a game using the system's configured emulator.
  static Future<bool> launchGame(Game game) async {
    final system = kSupportedSystems.firstWhere(
      (s) => s.id == game.systemId,
      orElse: () => throw Exception('System not found: ${game.systemId}'),
    );

    try {
      switch (system.id) {
        case 'psp':
          return await _launchPPSSPP(game);
        case 'nds':
          return await _launchDrastic(game);
        case 'psx':
          return await _launchEPSXe(game);
        default:
          return await _launchRetroArch(game, system);
      }
    } catch (e) {
      debugPrint('Failed to launch ${game.displayName}: $e');
      return false;
    }
  }

  // ── RetroArch (universal) ────────────────────────────────────────
  static Future<bool> _launchRetroArch(Game game, GameSystem system) async {
    // Map system ID to RetroArch core filename
    const coreMap = {
      'nes':     'nestopia_libretro_android.so',
      'snes':    'snes9x_libretro_android.so',
      'gba':     'mgba_libretro_android.so',
      'gbc':     'gambatte_libretro_android.so',
      'n64':     'mupen64plus_next_libretro_android.so',
      'genesis': 'genesis_plus_gx_libretro_android.so',
      'mame':    'mame_libretro_android.so',
    };

    final core = coreMap[system.id] ?? '';

    final intent = AndroidIntent(
      action: 'android.intent.action.MAIN',
      package: 'com.retroarch',
      componentName: 'com.retroarch/com.retroarch.browser.retroactivity.RetroActivityFuture',
      arguments: {
        'ROM': game.romPath,
        'LIBRETRO': '/data/data/com.retroarch/cores/$core',
        'CONFIGFILE': '/sdcard/RetroArch/retroarch.cfg',
        'IME': 'com.retroarch.browser.retroactivity.RetroActivityFuture',
      },
      flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
    );

    await intent.launch();
    return true;
  }

  // ── PPSSPP ───────────────────────────────────────────────────────
  static Future<bool> _launchPPSSPP(Game game) async {
    final intent = AndroidIntent(
      action: 'android.intent.action.VIEW',
      package: 'org.ppsspp.ppsspp',
      data: Uri.file(game.romPath).toString(),
      flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
    );
    await intent.launch();
    return true;
  }

  // ── DraStic (NDS) ────────────────────────────────────────────────
  static Future<bool> _launchDrastic(Game game) async {
    final intent = AndroidIntent(
      action: 'android.intent.action.VIEW',
      package: 'com.drastic.app.drastic',
      data: Uri.file(game.romPath).toString(),
      flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
    );
    await intent.launch();
    return true;
  }

  // ── ePSXe ────────────────────────────────────────────────────────
  static Future<bool> _launchEPSXe(Game game) async {
    final intent = AndroidIntent(
      action: 'android.intent.action.VIEW',
      package: 'com.epsxe.ePSXe',
      data: Uri.file(game.romPath).toString(),
      flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
    );
    await intent.launch();
    return true;
  }

  /// Check if an emulator is installed on the device.
  static Future<bool> isEmulatorInstalled(String packageName) async {
    // On Android you can query package manager; this is a placeholder.
    // In production use platform channels or device_apps package.
    return true;
  }
}
