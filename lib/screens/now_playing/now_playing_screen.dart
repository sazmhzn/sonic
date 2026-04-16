import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../../data/sample_data.dart';
import '../../presentation/widgets/shared_widgets.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = true;
  bool _isFavorite = false;
  double _progress = 0.39; // 01:42 / 04:15

  late final AnimationController _albumScaleController;
  late final Animation<double> _albumScale;

  @override
  void initState() {
    super.initState();
    _albumScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _albumScale = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _albumScaleController, curve: Curves.easeOutCubic),
    );
    // Start with scale-down (matching CSS scale(0.95) hover → 1.0)
  }

  @override
  void dispose() {
    _albumScaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Editorial gradient glow (radial from top) ─────────
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -1.2),
                  radius: 1.5,
                  colors: [
                    AppColors.primaryContainer.withValues(alpha: 0.2),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ),

          // ── Main content ──────────────────────────────────────
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Top bar
                _buildTopBar(),

                // Scrollable body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _staggeredItem(0, _buildAlbumArt()),
                        const SizedBox(height: 32),
                        _staggeredItem(1, _buildTrackInfo()),
                        const SizedBox(height: 24),
                        _staggeredItem(2, _buildProgressBar()),
                        const SizedBox(height: 24),
                        _staggeredItem(3, _buildPlaybackControls()),
                        const SizedBox(height: 40),
                        _staggeredItem(4, _buildLyricsSection()),
                        const SizedBox(height: 24),
                        _staggeredItem(5, _buildSecondaryControls()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Bottom Nav ────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════
  // WIDGETS
  // ════════════════════════════════════════════════════════════════

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            // Down‑chevron (collapses the Now Playing screen)
            ResponsiveScale(
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              'SONIC EDITORIAL',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: AppColors.onSurface,
              ),
            ),
            const Spacer(),
            ResponsiveScale(
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.settings_outlined,
                  color: AppColors.onSurfaceVariant,
                  size: 22,
                ),
              ),
            ),
            ResponsiveScale(
              onTap: () {},
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: SampleData.nowPlayingProfileUrl,
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _staggeredItem(int index, Widget child) {
    final double delay = index * 0.08;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Interval(delay.clamp(0.0, 1.0), (delay + 0.4).clamp(0.0, 1.0),
          curve: Curves.easeOutCubic),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  /// Album art with decorative offset border.
  Widget _buildAlbumArt() {
    return Center(
      child: SizedBox(
        width: 320,
        height: 320,
        child: Stack(
          children: [
            // Decorative ghost border
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    width: 2,
                  ),
                ),
              ),
            ),
            // Main album art
            Positioned(
              left: 0,
              top: 0,
              child: GestureDetector(
                onTapDown: (_) => _albumScaleController.forward(),
                onTapUp: (_) => _albumScaleController.reverse(),
                onTapCancel: () => _albumScaleController.reverse(),
                child: AnimatedBuilder(
                  animation: _albumScale,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _albumScale.value,
                      child: child,
                    );
                  },
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: SampleData.nowPlayingAlbumArtUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.surfaceContainerHigh,
                          ),
                        ),
                        // Subtle gradient at the bottom
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 80,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.4),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Neon Pulse',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'The Midnight Curator',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        ResponsiveScale(
          onTap: () => setState(() => _isFavorite = !_isFavorite),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              Icons.favorite,
              color:
                  _isFavorite ? AppColors.primary : AppColors.onSurfaceVariant,
              size: 26,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        // Track slider
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 5,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.surfaceContainerHighest,
            trackShape: const RoundedRectSliderTrackShape(),
          ),
          child: Slider(
            value: _progress,
            onChanged: (v) => setState(() => _progress = v),
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '01:42',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                  color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
              Text(
                '04:15',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                  color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaybackControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ResponsiveScale(
          onTap: () {},
          child: const Icon(Icons.shuffle,
              size: 24, color: AppColors.onSurfaceVariant),
        ),
        Row(
          children: [
            ResponsiveScale(
              onTap: () {},
              child: const Icon(Icons.skip_previous_rounded,
                  size: 44, color: AppColors.onSurface),
            ),
            const SizedBox(width: 20),
            // Play / Pause (big gradient button)
            ResponsiveScale(
              onTap: () => setState(() => _isPlaying = !_isPlaying),
              child: Container(
                width: 76,
                height: 76,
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
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(
                  _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: AppColors.onPrimary,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(width: 20),
            ResponsiveScale(
              onTap: () {},
              child: const Icon(Icons.skip_next_rounded,
                  size: 44, color: AppColors.onSurface),
            ),
          ],
        ),
        ResponsiveScale(
          onTap: () {},
          child: const Icon(Icons.repeat_rounded,
              size: 24, color: AppColors.primary),
        ),
      ],
    );
  }

  /// Glassmorphism lyrics card.
  Widget _buildLyricsSection() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.outlineVariant.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'LYRICS',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                      color: AppColors.primary,
                    ),
                  ),
                  const Icon(
                    Icons.fullscreen,
                    color: AppColors.onSurfaceVariant,
                    size: 22,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Lyrics lines
              _lyricLine(
                'Neon lights flicker in the dark',
                isActive: false,
              ),
              const SizedBox(height: 14),
              _lyricLine(
                'Tracing shadows where we left a mark',
                isActive: true,
              ),
              const SizedBox(height: 14),
              _lyricLine(
                'Electric pulses running through my veins',
                isActive: false,
              ),
              const SizedBox(height: 14),
              _lyricLine(
                'Washing away all the digital stains',
                isActive: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _lyricLine(String text, {required bool isActive}) {
    return Text(
      text,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: isActive
            ? AppColors.onSurface
            : AppColors.onSurfaceVariant.withValues(alpha: 0.4),
      ),
    );
  }

  Widget _buildSecondaryControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ResponsiveScale(
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.devices_outlined,
                color: AppColors.onSurfaceVariant, size: 24),
          ),
        ),
        ResponsiveScale(
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.share_outlined,
                color: AppColors.onSurfaceVariant, size: 24),
          ),
        ),
        ResponsiveScale(
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.queue_music_rounded,
                color: AppColors.onSurfaceVariant, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow.withValues(alpha: 0.7),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 40,
                offset: const Offset(0, -10),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(Icons.home_rounded, false, () {
                  Navigator.of(context).pop();
                }),
                _navItem(Icons.search_rounded, false, () {}),
                _navItem(Icons.library_music_rounded, true, () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, bool isActive, VoidCallback onTap) {
    return ResponsiveScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? AppColors.primary : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.background : AppColors.onSurfaceVariant,
          size: 26,
        ),
      ),
    );
  }
}
