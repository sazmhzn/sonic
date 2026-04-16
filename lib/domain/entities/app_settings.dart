/// Domain entity representing application settings.
class AppSettings {
  final bool darkMode;
  final bool pushNotifications;
  final bool emailNotifications;
  final String audioQuality; // 'low', 'normal', 'high', 'very_high'
  final bool downloadOverWifiOnly;
  final bool crossfade;
  final int crossfadeDuration; // seconds
  final bool showExplicitContent;
  final bool normalizeVolume;
  final String language;

  const AppSettings({
    this.darkMode = true,
    this.pushNotifications = true,
    this.emailNotifications = false,
    this.audioQuality = 'high',
    this.downloadOverWifiOnly = true,
    this.crossfade = false,
    this.crossfadeDuration = 5,
    this.showExplicitContent = true,
    this.normalizeVolume = true,
    this.language = 'English',
  });

  AppSettings copyWith({
    bool? darkMode,
    bool? pushNotifications,
    bool? emailNotifications,
    String? audioQuality,
    bool? downloadOverWifiOnly,
    bool? crossfade,
    int? crossfadeDuration,
    bool? showExplicitContent,
    bool? normalizeVolume,
    String? language,
  }) {
    return AppSettings(
      darkMode: darkMode ?? this.darkMode,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      audioQuality: audioQuality ?? this.audioQuality,
      downloadOverWifiOnly: downloadOverWifiOnly ?? this.downloadOverWifiOnly,
      crossfade: crossfade ?? this.crossfade,
      crossfadeDuration: crossfadeDuration ?? this.crossfadeDuration,
      showExplicitContent: showExplicitContent ?? this.showExplicitContent,
      normalizeVolume: normalizeVolume ?? this.normalizeVolume,
      language: language ?? this.language,
    );
  }
}
