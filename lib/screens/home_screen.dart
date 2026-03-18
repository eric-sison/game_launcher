// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/systems_data.dart';
import '../models/game_system.dart';
import '../services/rom_scanner.dart';
import '../theme/app_theme.dart';
import '../widgets/system_card.dart';
import 'game_list_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  final Map<String, int> _gameCounts = {};
  bool _loading = true;
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  // Currently selected tab
  int _selectedTab = 0;
  final List<_Tab> _tabs = [
    _Tab(icon: Icons.grid_view_rounded,   label: 'Systems'),
    _Tab(icon: Icons.star_rounded,        label: 'Favorites'),
    _Tab(icon: Icons.history_rounded,     label: 'Recent'),
    _Tab(icon: Icons.settings_rounded,    label: 'Settings'),
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _loadGameCounts();

    // Hide status bar for immersive launcher feel
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadGameCounts() async {
    for (final system in kSupportedSystems) {
      // Try real scan; fall back to mock count for demo
      final games = await RomScanner.scanSystem(system);
      final count = games.isEmpty
          ? RomScanner.getMockGames(system.id).length
          : games.length;
      if (mounted) {
        setState(() => _gameCounts[system.id] = count);
      }
    }
    if (mounted) {
      setState(() => _loading = false);
      _fadeCtrl.forward();
    }
  }

  void _openSystem(GameSystem system) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) =>
            GameListScreen(system: system),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.04, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOut),
              ),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 280),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top header ───────────────────────────────────────
            _buildHeader(),

            // ── Tab bar ──────────────────────────────────────────
            _buildTabBar(),

            // ── Content ──────────────────────────────────────────
            Expanded(
              child: _selectedTab == 3
                  ? const SettingsScreen()
                  : _selectedTab == 1
                      ? _buildFavoritesPlaceholder()
                      : _selectedTab == 2
                          ? _buildRecentPlaceholder()
                          : _buildSystemsGrid(),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          // Logo / title
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppTheme.accent, Color(0xFF7B68EE)],
                ).createShader(bounds),
                child: const Text(
                  'RETRO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 6,
                  ),
                ),
              ),
              const Text(
                'LAUNCHER',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 10,
                  letterSpacing: 5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const Spacer(),

          // Total games count
          if (!_loading)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.surfaceHigh,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.sports_esports_rounded,
                      color: AppTheme.accent, size: 15),
                  const SizedBox(width: 6),
                  Text(
                    '${_gameCounts.values.fold(0, (a, b) => a + b)} games',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ── Tab bar ────────────────────────────────────────────────────
  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 44,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: _tabs.asMap().entries.map((e) {
          final i = e.key;
          final tab = e.value;
          final selected = _selectedTab == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: selected ? AppTheme.accent.withOpacity(0.15) : null,
                  borderRadius: BorderRadius.circular(8),
                  border: selected
                      ? Border.all(
                          color: AppTheme.accent.withOpacity(0.4))
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(tab.icon,
                        size: 16,
                        color: selected
                            ? AppTheme.accent
                            : AppTheme.textDim),
                    if (selected) ...[
                      const SizedBox(width: 5),
                      Text(
                        tab.label,
                        style: const TextStyle(
                          color: AppTheme.accent,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── Systems grid ───────────────────────────────────────────────
  Widget _buildSystemsGrid() {
    if (_loading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppTheme.accent),
            SizedBox(height: 16),
            Text(
              'SCANNING ROMS...',
              style: TextStyle(
                color: AppTheme.textDim,
                fontSize: 12,
                letterSpacing: 3,
              ),
            ),
          ],
        ),
      );
    }

    return FadeTransition(
      opacity: _fadeAnim,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.95,
        ),
        itemCount: kSupportedSystems.length,
        itemBuilder: (context, index) {
          final system = kSupportedSystems[index];
          final count = _gameCounts[system.id] ?? 0;
          return SystemCard(
            system: system,
            gameCount: count,
            onTap: () => _openSystem(system),
          );
        },
      ),
    );
  }

  // ── Placeholder screens ────────────────────────────────────────
  Widget _buildFavoritesPlaceholder() => _Placeholder(
        icon: Icons.star_rounded,
        title: 'Favorites',
        subtitle: 'Star games to pin them here',
        color: Colors.amber,
      );

  Widget _buildRecentPlaceholder() => _Placeholder(
        icon: Icons.history_rounded,
        title: 'Recently Played',
        subtitle: 'Your play history will appear here',
        color: AppTheme.accentWarm,
      );
}

// ── Data class for tab items ────────────────────────────────────
class _Tab {
  final IconData icon;
  final String label;
  const _Tab({required this.icon, required this.label});
}

// ── Generic placeholder widget ─────────────────────────────────
class _Placeholder extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _Placeholder({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3), width: 1.5),
            ),
            child: Icon(icon, color: color, size: 34),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
