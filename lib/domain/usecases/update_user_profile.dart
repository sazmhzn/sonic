import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';

/// Single Responsibility: updates the user profile.
class UpdateUserProfileUseCase {
  final UserRepository _repository;
  const UpdateUserProfileUseCase(this._repository);

  Future<UserProfile> call(UserProfile profile) =>
      _repository.updateUserProfile(profile);
}
