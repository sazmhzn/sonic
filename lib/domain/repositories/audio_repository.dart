import '../../data/models.dart';

abstract class AudioRepository {
  Future<List<Track>> getLocalTracks();
  Future<bool> requestPermissions();
}
