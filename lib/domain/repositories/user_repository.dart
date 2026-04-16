import '../entities/user_profile.dart';

/// Abstract contract for user data access (Dependency Inversion Principle).
/// The domain layer defines WHAT is needed; the data layer provides HOW.
abstract class UserRepository {
  Future<UserProfile> getUserProfile();
  Future<UserProfile> updateUserProfile(UserProfile profile);
}
