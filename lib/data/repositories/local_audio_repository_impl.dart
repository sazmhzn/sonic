import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../domain/repositories/audio_repository.dart';
import '../models.dart';

class LocalAudioRepositoryImpl implements AudioRepository {
  final OnAudioQuery _audioQuery = OnAudioQuery();

  @override
  Future<bool> requestPermissions() async {
    if (await Permission.audio.request().isGranted ||
        await Permission.storage.request().isGranted) {
      return true;
    }
    return false;
  }

  @override
  Future<List<Track>> getLocalTracks() async {
    try {
      final List<SongModel> songs = await _audioQuery.querySongs(
        sortType: null,
        orderType: OrderType.ASC_OR_SMALLER,
        uriType: UriType.EXTERNAL,
        ignoreCase: true,
      );

      return songs.map((song) {
        return Track(
          title: song.title,
          artist: song.artist ?? 'Unknown Artist',
          albumName: song.album ?? 'Unknown Album',
          imageUrl: '', // We'll handle artwork separately or use a placeholder
          duration: _formatDuration(song.duration ?? 0),
          path: song.data,
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }

  String _formatDuration(int milliseconds) {
    final int seconds = (milliseconds / 1000).truncate();
    final int minutes = (seconds / 60).truncate();
    final int remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}
