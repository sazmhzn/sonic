class Track {
  final String title;
  final String artist;
  final String albumName;
  final String imageUrl;
  final String duration;
  final String? path;
  final bool isFavorite;

  const Track({
    required this.title,
    required this.artist,
    required this.albumName,
    required this.imageUrl,
    required this.duration,
    this.path,
    this.isFavorite = false,
  });
}

class Playlist {
  final String title;
  final String subtitle;
  final String imageUrl;

  const Playlist({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}
