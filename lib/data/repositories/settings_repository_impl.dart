import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

/// Concrete implementation of [SettingsRepository].
/// Backed by in‑memory defaults; swap with SharedPreferences / Hive easily.
class SettingsRepositoryImpl implements SettingsRepository {
  AppSettings _current = const AppSettings();

  @override
  Future<AppSettings> getSettings() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _current;
  }

  @override
  Future<AppSettings> updateSettings(AppSettings settings) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _current = settings;
    return _current;
  }
}
