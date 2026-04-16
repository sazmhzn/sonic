import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';

/// Single Responsibility: fetches the current user profile.
class GetUserProfileUseCase {
  final UserRepository _repository;
  const GetUserProfileUseCase(this._repository);

  Future<UserProfile> call() => _repository.getUserProfile();
}
