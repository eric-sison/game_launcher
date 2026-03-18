// lib/data/systems_data.dart
import 'package:flutter/material.dart';
import '../models/game_system.dart';

// ─────────────────────────────────────────────────────────────────
// Master list of supported systems
// Add or remove systems to suit your needs.
// ─────────────────────────────────────────────────────────────────

final List<GameSystem> kSupportedSystems = [
  GameSystem(
    id: 'nes',
    name: 'Nintendo Entertainment System',
    shortName: 'NES',
    manufacturer: 'Nintendo',
    releaseYear: 1983,
    emulatorPackage: 'com.retroarch',            // RetroArch
    romExtensions: ['nes', 'zip', '7z'],
    romPath: 'ROMs/NES',
    logoAsset: '🕹️',
    accentColor: const Color(0xFFE53935),
  ),
  GameSystem(
    id: 'snes',
    name: 'Super Nintendo',
    shortName: 'SNES',
    manufacturer: 'Nintendo',
    releaseYear: 1990,
    emulatorPackage: 'com.retroarch',
    romExtensions: ['sfc', 'smc', 'zip', '7z'],
    romPath: 'ROMs/SNES',
    logoAsset: '🎮',
    accentColor: const Color(0xFF7B1FA2),
  ),
  GameSystem(
    id: 'gba',
    name: 'Game Boy Advance',
    shortName: 'GBA',
    manufacturer: 'Nintendo',
    releaseYear: 2001,
    emulatorPackage: 'com.explusalpha.GbcEmu',  // My OldBoy / GBA.emu
    romExtensions: ['gba', 'zip', '7z'],
    romPath: 'ROMs/GBA',
    logoAsset: '🎯',
    accentColor: const Color(0xFF00897B),
  ),
  GameSystem(
    id: 'gbc',
    name: 'Game Boy Color',
    shortName: 'GBC',
    manufacturer: 'Nintendo',
    releaseYear: 1998,
    emulatorPackage: 'com.explusalpha.GbcEmu',
    romExtensions: ['gbc', 'gb', 'zip', '7z'],
    romPath: 'ROMs/GBC',
    logoAsset: '🔵',
    accentColor: const Color(0xFF039BE5),
  ),
  GameSystem(
    id: 'n64',
    name: 'Nintendo 64',
    shortName: 'N64',
    manufacturer: 'Nintendo',
    releaseYear: 1996,
    emulatorPackage: 'com.retroarch',
    romExtensions: ['z64', 'n64', 'v64', 'zip', '7z'],
    romPath: 'ROMs/N64',
    logoAsset: '🌟',
    accentColor: const Color(0xFFF57F17),
  ),
  GameSystem(
    id: 'nds',
    name: 'Nintendo DS',
    shortName: 'NDS',
    manufacturer: 'Nintendo',
    releaseYear: 2004,
    emulatorPackage: 'com.drastic.app.drastic',  // DraStic
    romExtensions: ['nds', 'zip', '7z'],
    romPath: 'ROMs/NDS',
    logoAsset: '📱',
    accentColor: const Color(0xFF6D4C41),
  ),
  GameSystem(
    id: 'psx',
    name: 'PlayStation',
    shortName: 'PS1',
    manufacturer: 'Sony',
    releaseYear: 1994,
    emulatorPackage: 'com.epsxe.ePSXe',          // ePSXe
    romExtensions: ['bin', 'cue', 'iso', 'img', 'pbp'],
    romPath: 'ROMs/PSX',
    logoAsset: '🎲',
    accentColor: const Color(0xFF1565C0),
  ),
  GameSystem(
    id: 'psp',
    name: 'PlayStation Portable',
    shortName: 'PSP',
    manufacturer: 'Sony',
    releaseYear: 2005,
    emulatorPackage: 'org.ppsspp.ppsspp',         // PPSSPP
    romExtensions: ['iso', 'cso', 'pbp'],
    romPath: 'ROMs/PSP',
    logoAsset: '🎰',
    accentColor: const Color(0xFF00838F),
  ),
  GameSystem(
    id: 'genesis',
    name: 'Sega Genesis / Mega Drive',
    shortName: 'Genesis',
    manufacturer: 'Sega',
    releaseYear: 1988,
    emulatorPackage: 'com.retroarch',
    romExtensions: ['md', 'gen', 'smd', 'zip', '7z'],
    romPath: 'ROMs/Genesis',
    logoAsset: '⚡',
    accentColor: const Color(0xFF2196F3),
  ),
  GameSystem(
    id: 'mame',
    name: 'Arcade (MAME)',
    shortName: 'MAME',
    manufacturer: 'Various',
    releaseYear: 1978,
    emulatorPackage: 'com.seleuco.mame4all',
    romExtensions: ['zip', '7z'],
    romPath: 'ROMs/MAME',
    logoAsset: '🕹️',
    accentColor: const Color(0xFFAD1457),
  ),
];
