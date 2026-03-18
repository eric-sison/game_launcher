// lib/models/game_system.dart

class GameSystem {
  final String id;
  final String name;
  final String shortName;
  final String manufacturer;
  final int releaseYear;
  final String emulatorPackage;   // Android package name of the emulator
  final List<String> romExtensions;
  final String romPath;           // Default scan path under /sdcard/ROMs/
  final String logoAsset;         // Asset path or emoji fallback
  final Color accentColor;

  const GameSystem({
    required this.id,
    required this.name,
    required this.shortName,
    required this.manufacturer,
    required this.releaseYear,
    required this.emulatorPackage,
    required this.romExtensions,
    required this.romPath,
    required this.logoAsset,
    required this.accentColor,
  });
}

// ─────────────────────────────────────────────
// Game model
// ─────────────────────────────────────────────

class Game {
  final String name;
  final String romPath;
  final String systemId;
  String? boxartPath;       // local cached path
  String? boxartUrl;        // remote URL from scraper
  String? description;
  String? developer;
  String? releaseYear;
  double rating;
  bool isFavorite;
  DateTime? lastPlayed;
  int playCount;

  Game({
    required this.name,
    required this.romPath,
    required this.systemId,
    this.boxartPath,
    this.boxartUrl,
    this.description,
    this.developer,
    this.releaseYear,
    this.rating = 0.0,
    this.isFavorite = false,
    this.lastPlayed,
    this.playCount = 0,
  });

  /// Display name: strips file extension and common tags like (USA), [!]
  String get displayName {
    String n = name
        .replaceAll(RegExp(r'\.(zip|7z|nes|sfc|smc|gba|gbc|gb|n64|z64|v64|iso|bin|cue|rom|nds|3ds)$',
            caseSensitive: false), '')
        .replaceAll(RegExp(r'\s*[\(\[].+?[\)\]]'), '')
        .trim();
    return n.isEmpty ? name : n;
  }
}
