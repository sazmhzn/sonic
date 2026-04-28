import 'package:audioplayers/audioplayers.dart';

import '../../data/models.dart';

class PlaybackManager {
  static final PlaybackManager _instance = PlaybackManager._internal();
  factory PlaybackManager() => _instance;
  PlaybackManager._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  Track? _currentTrack;
  bool _isPlaying = false;

  AudioPlayer get audioPlayer => _audioPlayer;
  Track? get currentTrack => _currentTrack;
  bool get isPlaying => _isPlaying;

  Stream<bool> get playingStream => _audioPlayer.onPlayerStateChanged
      .map((state) => state == PlayerState.playing);

  Future<void> play(Track track) async {
    if (track.path == null) return;
    
    _currentTrack = track;
    await _audioPlayer.play(DeviceFileSource(track.path!));
    _isPlaying = true;
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
    _isPlaying = false;
  }

  Future<void> resume() async {
    await _audioPlayer.resume();
    _isPlaying = true;
  }

  Future<void> togglePlayback() async {
    if (_isPlaying) {
      await pause();
    } else {
      await resume();
    }
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    _isPlaying = false;
    _currentTrack = null;
  }
}
