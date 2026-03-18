// lib/screens/game_list_screen.dart
import 'package:flutter/material.dart';
import '../models/game_system.dart';
import '../services/rom_scanner.dart';
import '../services/game_launcher.dart';
import '../widgets/game_tile.dart';
import '../theme/app_theme.dart';

class GameListScreen extends StatefulWidget {
  final GameSystem system;

  const GameListScreen({super.key, required this.system});

  @override
  State<GameListScreen> createState() => _GameListScreenState();
}

class _GameListScreenState extends State<GameListScreen> {
  List<Game> _games = [];
  List<Game> _filtered = [];
  bool _loading = true;
  String _searchQuery = '';
  bool _favoritesOnly = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadGames();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadGames() async {
    // Try real scan first; fall back to mock data for demo
    List<Game> games = await RomScanner.scanSystem(widget.system);
    if (games.isEmpty) {
      games = RomScanner.getMockGames(widget.system.id);
    }
    if (mounted) {
      setState(() {
        _games = games;
        _filtered = games;
        _loading = false;
      });
    }
  }

  void _applyFilter(String query) {
    setState(() {
      _searchQuery = query;
      _filtered = _games.where((g) {
        final matchSearch = g.displayName
            .toLowerCase()
            .contains(query.toLowerCase());
        final matchFav = !_favoritesOnly || g.isFavorite;
        return matchSearch && matchFav;
      }).toList();
    });
  }

  Future<void> _launchGame(Game game) async {
    final launched = await GameLauncherService.launchGame(game);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Could not launch emulator for ${widget.system.shortName}'),
          backgroundColor: Colors.red.shade800,
        ),
      );
    }
  }

  void _toggleFavorite(Game game) {
    setState(() {
      game.isFavorite = !game.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.system.accentColor;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          // ── Sliver App Bar ─────────────────────────────────────
          SliverAppBar(
            expandedHeight: 160,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.background,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: AppTheme.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding:
                  const EdgeInsets.only(left: 60, bottom: 16),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.system.shortName,
                    style: TextStyle(
                      color: color,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                    ),
                  ),
                  Text(
                    widget.system.name,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient background
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color.withOpacity(0.15),
                          AppTheme.background,
                        ],
                      ),
                    ),
                  ),
                  // Large emoji logo
                  Positioned(
                    right: 20,
                    top: 20,
                    child: Text(
                      widget.system.logoAsset,
                      style: const TextStyle(fontSize: 80),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Search + Filter bar ────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: TextField(
                        controller: _searchCtrl,
                        onChanged: _applyFilter,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search games...',
                          hintStyle: const TextStyle(
                              color: AppTheme.textDim, fontSize: 14),
                          prefixIcon: const Icon(Icons.search_rounded,
                              color: AppTheme.textDim, size: 18),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Favorites filter toggle
                  GestureDetector(
                    onTap: () {
                      setState(() => _favoritesOnly = !_favoritesOnly);
                      _applyFilter(_searchQuery);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        color: _favoritesOnly
                            ? Colors.amber.withOpacity(0.15)
                            : AppTheme.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _favoritesOnly
                              ? Colors.amber
                              : AppTheme.border,
                        ),
                      ),
                      child: Icon(
                        _favoritesOnly
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color:
                            _favoritesOnly ? Colors.amber : AppTheme.textDim,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Game count ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                '${_filtered.length} games',
                style: const TextStyle(
                  color: AppTheme.textDim,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // ── Game list ─────────────────────────────────────────
          if (_loading)
            const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(color: AppTheme.accent),
              ),
            )
          else if (_filtered.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.inbox_rounded,
                        color: AppTheme.textDim, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'No games found',
                      style: TextStyle(
                          color: AppTheme.textSecondary, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Place ROMs in /sdcard/${widget.system.romPath}',
                      style: const TextStyle(
                          color: AppTheme.textDim, fontSize: 13),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final game = _filtered[index];
                  return GameTile(
                    game: game,
                    accentColor: color,
                    onTap: () => _launchGame(game),
                    onFavoriteToggle: () => _toggleFavorite(game),
                  );
                },
                childCount: _filtered.length,
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}
