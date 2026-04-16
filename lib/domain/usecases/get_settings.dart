import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

/// Single Responsibility: retrieves application settings.
class GetSettingsUseCase {
  final SettingsRepository _repository;
  const GetSettingsUseCase(this._repository);

  Future<AppSettings> call() => _repository.getSettings();
}
