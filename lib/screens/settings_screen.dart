// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _romRootPath = '/sdcard/ROMs';
  bool _immersiveMode = true;
  bool _showGameCount = true;
  bool _autoScrape = false;
  String _scraperSource = 'ScreenScraper';
  String _gridSize = '2 columns';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 8),

        // ── ROM Paths section ──────────────────────────────────
        _SectionHeader(label: 'ROM LIBRARY'),
        _SettingTile(
          icon: Icons.folder_rounded,
          iconColor: AppTheme.accentWarm,
          title: 'ROM Root Path',
          subtitle: _romRootPath,
          onTap: () => _editRomPath(),
        ),
        _SettingTile(
          icon: Icons.refresh_rounded,
          iconColor: AppTheme.accent,
          title: 'Rescan Library',
          subtitle: 'Refresh all ROM collections',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Rescanning library...')),
            );
          },
        ),

        // ── Scraper section ────────────────────────────────────
        _SectionHeader(label: 'METADATA SCRAPER'),
        _SettingToggle(
          icon: Icons.image_search_rounded,
          iconColor: const Color(0xFF7B68EE),
          title: 'Auto-Scrape on Scan',
          subtitle: 'Fetch artwork & info automatically',
          value: _autoScrape,
          onChanged: (v) => setState(() => _autoScrape = v),
        ),
        _SettingTile(
          icon: Icons.dns_rounded,
          iconColor: const Color(0xFF7B68EE),
          title: 'Scraper Source',
          subtitle: _scraperSource,
          onTap: () => _pickScraperSource(),
        ),

        // ── Display section ────────────────────────────────────
        _SectionHeader(label: 'DISPLAY'),
        _SettingTile(
          icon: Icons.grid_on_rounded,
          iconColor: Colors.teal,
          title: 'Grid Columns',
          subtitle: _gridSize,
          onTap: () => _pickGridSize(),
        ),
        _SettingToggle(
          icon: Icons.fullscreen_rounded,
          iconColor: Colors.teal,
          title: 'Immersive Mode',
          subtitle: 'Hide system navigation bar',
          value: _immersiveMode,
          onChanged: (v) => setState(() => _immersiveMode = v),
        ),
        _SettingToggle(
          icon: Icons.tag_rounded,
          iconColor: Colors.teal,
          title: 'Show Game Count',
          subtitle: 'Display number of ROMs per system',
          value: _showGameCount,
          onChanged: (v) => setState(() => _showGameCount = v),
        ),

        // ── About section ──────────────────────────────────────
        _SectionHeader(label: 'ABOUT'),
        _SettingTile(
          icon: Icons.info_outline_rounded,
          iconColor: AppTheme.textDim,
          title: 'RetroLauncher',
          subtitle: 'Version 1.0.0 · Built with Flutter',
          onTap: () {},
        ),

        const SizedBox(height: 32),
      ],
    );
  }

  void _editRomPath() async {
    final ctrl = TextEditingController(text: _romRootPath);
    final result = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.surfaceHigh,
        title: const Text('ROM Root Path',
            style: TextStyle(color: AppTheme.textPrimary)),
        content: TextField(
          controller: ctrl,
          style: const TextStyle(color: AppTheme.textPrimary),
          decoration: const InputDecoration(
            hintText: '/sdcard/ROMs',
            hintStyle: TextStyle(color: AppTheme.textDim),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, ctrl.text),
            child: const Text('Save',
                style: TextStyle(color: AppTheme.accent)),
          ),
        ],
      ),
    );
    if (result != null) setState(() => _romRootPath = result);
  }

  void _pickScraperSource() async {
    final options = ['ScreenScraper', 'IGDB', 'TheGamesDB'];
    final result = await showDialog<String>(
      context: context,
      builder: (_) => SimpleDialog(
        backgroundColor: AppTheme.surfaceHigh,
        title: const Text('Scraper Source',
            style: TextStyle(color: AppTheme.textPrimary)),
        children: options
            .map((o) => SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, o),
                  child: Text(o,
                      style: TextStyle(
                          color: o == _scraperSource
                              ? AppTheme.accent
                              : AppTheme.textPrimary)),
                ))
            .toList(),
      ),
    );
    if (result != null) setState(() => _scraperSource = result);
  }

  void _pickGridSize() async {
    final options = ['1 column', '2 columns', '3 columns'];
    final result = await showDialog<String>(
      context: context,
      builder: (_) => SimpleDialog(
        backgroundColor: AppTheme.surfaceHigh,
        title: const Text('Grid Columns',
            style: TextStyle(color: AppTheme.textPrimary)),
        children: options
            .map((o) => SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, o),
                  child: Text(o,
                      style: TextStyle(
                          color: o == _gridSize
                              ? AppTheme.accent
                              : AppTheme.textPrimary)),
                ))
            .toList(),
      ),
    );
    if (result != null) setState(() => _gridSize = result);
  }
}

// ── Helper widgets ─────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 0, 8),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.textDim,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  Text(subtitle,
                      style: const TextStyle(
                          color: AppTheme.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: AppTheme.textDim, size: 18),
          ],
        ),
      ),
    );
  }
}

class _SettingToggle extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingToggle({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                Text(subtitle,
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.accent,
            inactiveTrackColor: AppTheme.border,
          ),
        ],
      ),
    );
  }
}
