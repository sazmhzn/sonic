import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/audio/playback_manager.dart';
import '../../data/models.dart';
import '../../data/repositories/local_audio_repository_impl.dart';
import '../../presentation/widgets/shared_widgets.dart';

class LocalSongsScreen extends StatefulWidget {
  const LocalSongsScreen({super.key});

  @override
  State<LocalSongsScreen> createState() => _LocalSongsScreenState();
}

class _LocalSongsScreenState extends State<LocalSongsScreen> {
  final LocalAudioRepositoryImpl _repository = LocalAudioRepositoryImpl();
  final PlaybackManager _playbackManager = PlaybackManager();
  List<Track> _tracks = [];
  bool _isLoading = true;
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermissionsAndFetchTracks();
  }

  Future<void> _checkPermissionsAndFetchTracks() async {
    final granted = await _repository.requestPermissions();
    if (mounted) {
      setState(() {
        _hasPermission = granted;
      });
    }

    if (granted) {
      final tracks = await _repository.getLocalTracks();
      if (mounted) {
        setState(() {
          _tracks = tracks;
          _isLoading = false;
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppBackground(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: ScreenTopBar(title: 'Local Library'),
            ),
            if (_isLoading)
              const SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              )
            else if (!_hasPermission)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline, size: 64, color: AppColors.onSurfaceVariant),
                      const SizedBox(height: 16),
                      Text(
                        'Permissions Required',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Please grant storage permissions to access local songs.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _checkPermissionsAndFetchTracks,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.background,
                        ),
                        child: const Text('Grant Permission'),
                      ),
                    ],
                  ),
                ),
              )
            else if (_tracks.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Text(
                    'No local songs found.',
                    style: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final track = _tracks[index];
                      return _LocalTrackTile(
                        track: track,
                        onTap: () => _playbackManager.play(track),
                      );
                    },
                    childCount: _tracks.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LocalTrackTile extends StatelessWidget {
  final Track track;
  final VoidCallback onTap;

  const _LocalTrackTile({required this.track, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.music_note, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        track.artist,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          color: AppColors.onSurfaceVariant,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        track.duration,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.play_arrow_rounded, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
