import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_settings.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/update_settings.dart';
import '../../domain/usecases/update_user_profile.dart';

/// Poor‑man's service locator – keeps the app lightweight without
/// pulling in get_it or riverpod.  Initialises concrete implementations
/// once and exposes use cases through a single import.
class ServiceLocator {
  ServiceLocator._();
  static final ServiceLocator instance = ServiceLocator._();

  // ── Repositories (singletons) ──────────────────────────────────
  late final UserRepository _userRepository = UserRepositoryImpl();
  late final SettingsRepository _settingsRepository = SettingsRepositoryImpl();

  // ── Use Cases ──────────────────────────────────────────────────
  late final GetUserProfileUseCase getUserProfile =
      GetUserProfileUseCase(_userRepository);
  late final UpdateUserProfileUseCase updateUserProfile =
      UpdateUserProfileUseCase(_userRepository);
  late final GetSettingsUseCase getSettings =
      GetSettingsUseCase(_settingsRepository);
  late final UpdateSettingsUseCase updateSettings =
      UpdateSettingsUseCase(_settingsRepository);
}
