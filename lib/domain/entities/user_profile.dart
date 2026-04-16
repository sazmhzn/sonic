/// Domain entity representing a user profile.
/// Pure Dart class – no framework dependencies.
class UserProfile {
  final String id;
  final String displayName;
  final String email;
  final String avatarUrl;
  final String bio;
  final int followersCount;
  final int followingCount;
  final int playlistsCount;
  final List<String> favoriteGenres;

  const UserProfile({
    required this.id,
    required this.displayName,
    required this.email,
    required this.avatarUrl,
    this.bio = '',
    this.followersCount = 0,
    this.followingCount = 0,
    this.playlistsCount = 0,
    this.favoriteGenres = const [],
  });

  UserProfile copyWith({
    String? displayName,
    String? email,
    String? avatarUrl,
    String? bio,
    int? followersCount,
    int? followingCount,
    int? playlistsCount,
    List<String>? favoriteGenres,
  }) {
    return UserProfile(
      id: id,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      playlistsCount: playlistsCount ?? this.playlistsCount,
      favoriteGenres: favoriteGenres ?? this.favoriteGenres,
    );
  }
}
