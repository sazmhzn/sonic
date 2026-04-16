import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/user_repository.dart';
import '../sample_data.dart';

/// Concrete implementation of [UserRepository].
/// Currently backed by in‑memory sample data; can be swapped for
/// a real API/DB without changing any presentation code (OCP + LSP).
class UserRepositoryImpl implements UserRepository {
  UserProfile _current = UserProfile(
    id: 'usr_001',
    displayName: 'Alex Rivera',
    email: 'alex.rivera@sonic.fm',
    avatarUrl: SampleData.profileImageUrl,
    bio: 'Music lover. Night owl. Vinyl collector.\nCurating sounds from the future.',
    followersCount: 2847,
    followingCount: 312,
    playlistsCount: 48,
    favoriteGenres: const [
      'Synthwave',
      'Lo‑fi',
      'Indie',
      'Electronic',
      'Ambient',
    ],
  );

  @override
  Future<UserProfile> getUserProfile() async {
    // Simulate network latency
    await Future.delayed(const Duration(milliseconds: 350));
    return _current;
  }

  @override
  Future<UserProfile> updateUserProfile(UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _current = profile;
    return _current;
  }
}
