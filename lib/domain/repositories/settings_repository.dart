import '../entities/app_settings.dart';

/// Abstract contract for settings data access.
abstract class SettingsRepository {
  Future<AppSettings> getSettings();
  Future<AppSettings> updateSettings(AppSettings settings);
}
