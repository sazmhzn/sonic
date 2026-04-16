import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

/// Single Responsibility: persists updated application settings.
class UpdateSettingsUseCase {
  final SettingsRepository _repository;
  const UpdateSettingsUseCase(this._repository);

  Future<AppSettings> call(AppSettings settings) =>
      _repository.updateSettings(settings);
}
