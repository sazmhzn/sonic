import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/search/search_screen.dart';
import '../../presentation/screens/browse/browse_screen.dart';
import '../now_playing/now_playing_screen.dart';
import '../../presentation/widgets/shared_widgets.dart';
import '../library/local_songs_screen.dart';
import '../../core/audio/playback_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Scrollable content ──────────────────────────────────
          CustomScrollView(
            slivers: [
              // Top App Bar
              SliverAppBar(
                pinned: true,
                backgroundColor: AppColors.background,
                surfaceTintColor: Colors.transparent,
                toolbarHeight: 64,
                title: Text(
                  'Sonic Editorial',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: AppColors.onSurface,
                  ),
                ),
                centerTitle: true,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Center(
                    child: ResponsiveScale(
                      onTap: () => _navigateSlide(context, const ProfileScreen()),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: SampleData.profileImageUrl,
                          width: 32,
                          height: 32,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 32,
                            height: 32,
                            color: AppColors.surfaceContainerHigh,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                actions: [
                  ResponsiveScale(
                    onTap: () => _navigateSlide(context, const SettingsScreen()),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(
                        Icons.settings_outlined,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),

              // Main content
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 160),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildGreetingSection(),
                    const SizedBox(height: 24),
                    _StaggeredHomeList(
                      children: [
                        _buildHeroCard(context),
                        const SizedBox(height: 16),
                        _buildRecentGrid(),
                        const SizedBox(height: 40),
                        _buildMadeForYouSection(),
                        const SizedBox(height: 40),
                        _buildTrendingSection(context),
                      ],
                    ),
                  ]),
                ),
              ),
            ],
          ),

          // ── Mini Player ────────────────────────────────────────
          Positioned(
            left: 16,
            right: 16,
            bottom: 88,
            child: _buildMiniPlayer(context),
          ),

          // ── Bottom Nav ─────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AppBottomNav(
              activeIndex: 0,
              onTap: (i) {
                if (i == 0) return;
                if (i == 1) {
                  _navigateSlide(context, const SearchScreen());
                } else if (i == 2) {
                  _navigateSlide(context, const BrowseScreen());
                } else if (i == 3) {
                  _navigateSlide(context, const LocalSongsScreen());
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return ResponsiveScale(
      onTap: () => _navigateToNowPlaying(context),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.surfaceContainerLow,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            CachedNetworkImage(
              imageUrl: SampleData.heroImageUrl,
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.4),
              colorBlendMode: BlendMode.darken,
              placeholder: (context, url) => Container(
                color: AppColors.surfaceContainerLow,
              ),
            ),

            // Gradient overlay
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.background],
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CONTINUE LISTENING',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cyberpunk Essentials 2077',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _playButton(onTap: () => _navigateToNowPlaying(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildGreetingSection() {
    return Text(
      'Good morning',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 34,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: AppColors.onSurface,
      ),
    );
  }

  /// 2‑column recent playlist grid (matching the 4 small cards).
  Widget _buildRecentGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 64,
      ),
      itemCount: SampleData.recentPlaylists.length,
      itemBuilder: (context, index) {
        final p = SampleData.recentPlaylists[index];
        return _RecentPlaylistTile(playlist: p);
      },
    );
  }

  /// Horizontal‑scrolling "Made for you" cards.
  Widget _buildMadeForYouSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Made for you',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Curated based on your recent activity',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            Text(
              'View All',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: SampleData.recommendations.length,
            separatorBuilder: (context, index) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              final p = SampleData.recommendations[index];
              return _RecommendationCard(playlist: p);
            },
          ),
        ),
      ],
    );
  }

  /// "Trending globally" numbered track list.
  Widget _buildTrendingSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trending globally',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: List.generate(
              SampleData.trendingTracks.length,
              (i) => _TrendingTrackRow(
                index: i + 1,
                track: SampleData.trendingTracks[i],
                onTap: () => _navigateToNowPlaying(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Mini‑player bar, tapping navigates to Now Playing.
  Widget _buildMiniPlayer(BuildContext context) {
    final playbackManager = PlaybackManager();
    return StreamBuilder<bool>(
      stream: playbackManager.playingStream,
      builder: (context, snapshot) {
        final track = playbackManager.currentTrack;
        final isPlaying = snapshot.data ?? playbackManager.isPlaying;

        if (track == null) return const SizedBox.shrink();

        return ResponsiveScale(
          onTap: () => _navigateToNowPlaying(context),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.05),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.4),
                      blurRadius: 40,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: track.imageUrl.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: track.imageUrl,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 40,
                                    height: 40,
                                    color: AppColors.surfaceContainerHigh,
                                    child: const Icon(Icons.music_note, color: AppColors.primary, size: 20),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  track.title,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.onSurface,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  track.artist,
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: AppColors.primary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          ResponsiveScale(
                            onTap: () => playbackManager.togglePlayback(),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Icon(
                                isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                                color: AppColors.onSurface,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Progress bar
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: StreamBuilder<Duration>(
                        stream: playbackManager.audioPlayer.onPositionChanged,
                        builder: (context, posSnapshot) {
                          return StreamBuilder<Duration?>(
                            stream: playbackManager.audioPlayer.onDurationChanged,
                            builder: (context, durSnapshot) {
                              final position = posSnapshot.data ?? Duration.zero;
                              final duration = durSnapshot.data ?? Duration.zero;
                              final double progress = duration.inMilliseconds > 0
                                  ? position.inMilliseconds / duration.inMilliseconds
                                  : 0.0;

                              return Container(
                                height: 3,
                                color: Colors.white.withValues(alpha: 0.1),
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: progress.clamp(0.0, 1.0),
                                  child: Container(
                                    height: 3,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(14),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Bottom nav extracted to shared widget (`AppBottomNav`).

  /// Gradient play button.
  Widget _playButton({VoidCallback? onTap}) {
    return ResponsiveScale(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryContainer],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.play_arrow_rounded,
          color: AppColors.onPrimary,
          size: 28,
        ),
      ),
    );
  }

  void _navigateToNowPlaying(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const NowPlayingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.1), // Subtle upwards entry
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: const Cubic(0.23, 1, 0.32, 1),
            )),
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _navigateSlide(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: const Cubic(0.23, 1, 0.32, 1),
            )),
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}

class _StaggeredHomeList extends StatefulWidget {
  final List<Widget> children;
  const _StaggeredHomeList({required this.children});

  @override
  State<_StaggeredHomeList> createState() => _StaggeredHomeListState();
}

class _StaggeredHomeListState extends State<_StaggeredHomeList>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.children.length, (index) {
        final double delay = index * 0.05;
        final animation = CurvedAnimation(
          parent: _ctrl,
          curve: Interval(
            delay.clamp(0.0, 1.0),
            (delay + 0.4).clamp(0.0, 1.0),
            curve: Curves.easeOut,
          ),
        );

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return FadeTransition(
              opacity: animation,
              child: Transform.translate(
                offset: Offset(0, 12 * (1 - animation.value)),
                child: child,
              ),
            );
          },
          child: widget.children[index],
        );
      }),
    );
  }
}

// ══════════════════════════════════════════════════════════════════
// PRIVATE SUB‑WIDGETS
// ══════════════════════════════════════════════════════════════════

/// Small rectangular tile showing a recent playlist (image + title).
class _RecentPlaylistTile extends StatelessWidget {
  final Playlist playlist;
  const _RecentPlaylistTile({required this.playlist});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            CachedNetworkImage(
              imageUrl: playlist.imageUrl,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 56,
                height: 56,
                color: AppColors.surfaceContainerHigh,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                playlist.title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}

/// Larger "editorial" card for horizontal scrolling recommendations.
class _RecommendationCard extends StatelessWidget {
  final Playlist playlist;
  const _RecommendationCard({required this.playlist});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      child: SizedBox(
        width: 160,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Album art
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.surfaceContainerLow,
              ),
              clipBehavior: Clip.antiAlias,
              child: CachedNetworkImage(
                imageUrl: playlist.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.surfaceContainerHigh,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              playlist.title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              playlist.subtitle,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.onSurfaceVariant,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// A numbered row inside the "Trending globally" list.
class _TrendingTrackRow extends StatelessWidget {
  final int index;
  final Track track;
  final VoidCallback? onTap;
  const _TrendingTrackRow({
    required this.index,
    required this.track,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 28,
              child: Text(
                index.toString().padLeft(2, '0'),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(
                imageUrl: track.imageUrl,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 48,
                  height: 48,
                  color: AppColors.surfaceContainerHigh,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    track.artist,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.favorite,
              size: 20,
              color: track.isFavorite
                  ? AppColors.primary
                  : AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 40,
              child: Text(
                track.duration,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Single item in the bottom navigation bar.
// Nav item extracted to shared widget.
