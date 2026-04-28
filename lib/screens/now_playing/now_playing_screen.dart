import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../../presentation/widgets/shared_widgets.dart';
import '../../core/audio/playback_manager.dart';
import '../../data/models.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen>
    with SingleTickerProviderStateMixin {
  final PlaybackManager _playbackManager = PlaybackManager();
  bool _isFavorite = false;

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
      body: AppBackground(
        glowAlpha: 0.20,
        child: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  ScreenTopBar(
                    title: 'Now Playing',
                    leadingIcon: Icons.keyboard_arrow_down_rounded,
                    actions: const [
                      AppIconButton(icon: Icons.settings_outlined),
                      SizedBox(width: 4),
                    ],
                  ),
                  StreamBuilder<bool>(
                    stream: _playbackManager.playingStream,
                    builder: (context, snapshot) {
                      final track = _playbackManager.currentTrack;
                      if (track == null) {
                        return const Expanded(child: Center(child: Text('No song playing')));
                      }
                      return Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.screenPadding,
                            8,
                            AppSpacing.screenPadding,
                            120,
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 8),
                              _staggeredItem(0, _buildAlbumArt(track)),
                              const SizedBox(height: 32),
                              _staggeredItem(1, _buildTrackInfo(track)),
                              const SizedBox(height: 24),
                              _staggeredItem(2, _buildProgressBar()),
                              const SizedBox(height: 24),
                              _staggeredItem(3, _buildPlaybackControls(snapshot.data ?? _playbackManager.isPlaying)),
                              const SizedBox(height: 40),
                              _staggeredItem(4, _buildLyricsSection()),
                              const SizedBox(height: 24),
                              _staggeredItem(5, _buildSecondaryControls()),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNav(
                activeIndex: 3,
                onTap: (i) {
                  if (i == 0) Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════
  // WIDGETS
  // ════════════════════════════════════════════════════════════════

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
  Widget _buildAlbumArt(Track track) {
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
                          track.imageUrl.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: track.imageUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: AppColors.surfaceContainerHigh,
                                  ),
                                )
                              : Container(
                                  color: AppColors.surfaceContainerHigh,
                                  child: const Icon(Icons.music_note, color: AppColors.primary, size: 100),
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

  Widget _buildTrackInfo(Track track) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                track.title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: AppColors.onSurface,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                track.artist,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
    return StreamBuilder<Duration>(
      stream: _playbackManager.audioPlayer.onPositionChanged,
      builder: (context, posSnapshot) {
        return StreamBuilder<Duration?>(
          stream: _playbackManager.audioPlayer.onDurationChanged,
          builder: (context, durSnapshot) {
            final position = posSnapshot.data ?? Duration.zero;
            final duration = durSnapshot.data ?? Duration.zero;
            final double value = duration.inMilliseconds > 0
                ? position.inMilliseconds / duration.inMilliseconds
                : 0.0;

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
                    value: value.clamp(0.0, 1.0),
                    onChanged: (v) {
                      final targetMs = v * duration.inMilliseconds;
                      _playbackManager.audioPlayer.seek(Duration(milliseconds: targetMs.toInt()));
                    },
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(position),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.5,
                          color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                        ),
                      ),
                      Text(
                        _formatDuration(duration),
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
          },
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  Widget _buildPlaybackControls(bool isPlaying) {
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
              onTap: () => _playbackManager.togglePlayback(),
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
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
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
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              SectionHeader(title: 'LYRICS'),
              Icon(
                Icons.fullscreen,
                color: AppColors.onSurfaceVariant,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _lyricLine('Neon lights flicker in the dark', isActive: false),
          const SizedBox(height: 14),
          _lyricLine('Tracing shadows where we left a mark', isActive: true),
          const SizedBox(height: 14),
          _lyricLine('Electric pulses running through my veins', isActive: false),
          const SizedBox(height: 14),
          _lyricLine('Washing away all the digital stains', isActive: false),
        ],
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

  // Bottom nav extracted to shared widget (`AppBottomNav`).
}
