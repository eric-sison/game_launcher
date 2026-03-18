// lib/services/rom_scanner.dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/game_system.dart';

class RomScanner {
  // ── Scan all ROMs for a given system ──────────────────────────────
  static Future<List<Game>> scanSystem(GameSystem system) async {
    final List<Game> games = [];

    // Primary scan location: /sdcard/ROMs/<system>
    final List<String> scanPaths = [
      '/sdcard/${system.romPath}',
      '/sdcard/Emulation/roms/${system.id}',
      '/storage/emulated/0/${system.romPath}',
    ];

    for (final path in scanPaths) {
      final dir = Directory(path);
      if (await dir.exists()) {
        await _scanDirectory(dir, system, games);
      }
    }

    // Sort alphabetically by display name
    games.sort((a, b) => a.displayName.compareTo(b.displayName));
    return games;
  }

  static Future<void> _scanDirectory(
    Directory dir,
    GameSystem system,
    List<Game> games,
  ) async {
    try {
      final entities = await dir.list(recursive: false).toList();
      for (final entity in entities) {
        if (entity is File) {
          final ext = entity.path.split('.').last.toLowerCase();
          if (system.romExtensions.contains(ext)) {
            final filename = entity.path.split('/').last;
            games.add(Game(
              name: filename,
              romPath: entity.path,
              systemId: system.id,
            ));
          }
        }
      }
    } catch (e) {
      // Directory not accessible — skip silently
      debugPrint('ROM scan error for ${dir.path}: $e');
    }
  }

  // ── Mock data for UI development / demo ───────────────────────────
  static List<Game> getMockGames(String systemId) {
    final mockLibrary = {
      'nes': [
        'Super Mario Bros.',
        'The Legend of Zelda',
        'Mega Man 2',
        'Metroid',
        'Contra',
        'Castlevania',
        'DuckTales',
        'Kirby\'s Adventure',
        'Ninja Gaiden',
        'Punch-Out!!',
        'Tetris',
        'Battletoads',
      ],
      'snes': [
        'Super Mario World',
        'The Legend of Zelda: A Link to the Past',
        'Super Metroid',
        'Donkey Kong Country',
        'Chrono Trigger',
        'Final Fantasy VI',
        'Street Fighter II Turbo',
        'Super Mario Kart',
        'Yoshi\'s Island',
        'EarthBound',
      ],
      'gba': [
        'Pokémon FireRed',
        'Pokémon Emerald',
        'Metroid Fusion',
        'Castlevania: Aria of Sorrow',
        'Golden Sun',
        'Final Fantasy Tactics Advance',
        'Mother 3',
        'Kirby & the Amazing Mirror',
        'Advance Wars',
        'Fire Emblem',
      ],
      'psx': [
        'Final Fantasy VII',
        'Metal Gear Solid',
        'Castlevania: Symphony of the Night',
        'Crash Bandicoot',
        'Spyro the Dragon',
        'Resident Evil 2',
        'Tekken 3',
        'Gran Turismo 2',
        'Tony Hawk\'s Pro Skater 2',
        'Silent Hill',
      ],
      'n64': [
        'Super Mario 64',
        'The Legend of Zelda: Ocarina of Time',
        'GoldenEye 007',
        'Banjo-Kazooie',
        'Donkey Kong 64',
        'Star Fox 64',
        'Mario Kart 64',
        'Paper Mario',
        'Perfect Dark',
        'Majora\'s Mask',
      ],
    };

    final names = mockLibrary[systemId] ??
        List.generate(8, (i) => 'Game ${i + 1}');

    return names
        .map((n) => Game(
              name: n,
              romPath: '/sdcard/ROMs/$systemId/$n.zip',
              systemId: systemId,
              description:
                  'A classic game for the ${systemId.toUpperCase()} system.',
              rating: (names.indexOf(n) % 5 + 3).toDouble(),
            ))
        .toList();
  }
}
