import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/app_settings.dart';
import '../../widgets/shared_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;

  AppSettings? _settings;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await ServiceLocator.instance.getSettings();
    if (!mounted) return;
    setState(() {
      _settings = settings;
      _isLoading = false;
    });
    _fadeCtrl.forward();
  }

  Future<void> _updateSetting(AppSettings Function(AppSettings) updater) async {
    final updated = updater(_settings!);
    setState(() => _settings = updated);
    await ServiceLocator.instance.updateSettings(updated);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Radial glow
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -1.3),
                  radius: 1.4,
                  colors: [
                    AppColors.primaryContainer.withValues(alpha: 0.12),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ),

          Column(
            children: [
              const ScreenTopBar(title: 'Settings'),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2.5,
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
                        child: Column(
                          children: [
                            _staggeredItem(0, _buildPlaybackSection()),
                            const SizedBox(height: 20),
                            _staggeredItem(1, _buildAudioQualitySection()),
                            const SizedBox(height: 20),
                            _staggeredItem(2, _buildNotificationsSection()),
                            const SizedBox(height: 20),
                            _staggeredItem(3, _buildContentSection()),
                            const SizedBox(height: 20),
                            _staggeredItem(4, _buildStorageSection()),
                            const SizedBox(height: 20),
                            _staggeredItem(5, _buildAboutSection()),
                            const SizedBox(height: 32),
                            _staggeredItem(6, _buildLogoutButton()),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════
  // SECTIONS
  // ════════════════════════════════════════════════════════════════

  Widget _buildPlaybackSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'PLAYBACK'),
          const SizedBox(height: 20),
          _toggleRow(
            icon: Icons.graphic_eq_rounded,
            title: 'Crossfade',
            subtitle: 'Smooth transition between tracks',
            value: _settings!.crossfade,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(crossfade: v)),
          ),
          if (_settings!.crossfade) ...[
            const SizedBox(height: 16),
            _sliderRow(
              label:
                  'Duration: ${_settings!.crossfadeDuration}s',
              value: _settings!.crossfadeDuration.toDouble(),
              min: 1,
              max: 12,
              onChanged: (v) => _updateSetting(
                  (s) => s.copyWith(crossfadeDuration: v.round())),
            ),
          ],
          const SizedBox(height: 12),
          _toggleRow(
            icon: Icons.volume_up_rounded,
            title: 'Normalize Volume',
            subtitle: 'Set the same volume level for all tracks',
            value: _settings!.normalizeVolume,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(normalizeVolume: v)),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioQualitySection() {
    final qualities = ['low', 'normal', 'high', 'very_high'];
    final qualityLabels = {
      'low': 'Low  ·  24 kbps',
      'normal': 'Normal  ·  96 kbps',
      'high': 'High  ·  160 kbps',
      'very_high': 'Very High  ·  320 kbps',
    };

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'AUDIO QUALITY'),
          const SizedBox(height: 20),
          ...qualities.map((q) {
            final isSelected = _settings!.audioQuality == q;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ResponsiveScale(
                onTap: () =>
                    _updateSetting((s) => s.copyWith(audioQuality: q)),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.3)
                          : AppColors.outlineVariant.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.onSurfaceVariant,
                        size: 22,
                      ),
                      const SizedBox(width: 14),
                      Text(
                        qualityLabels[q]!,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNotificationsSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'NOTIFICATIONS'),
          const SizedBox(height: 20),
          _toggleRow(
            icon: Icons.notifications_active_outlined,
            title: 'Push Notifications',
            subtitle: 'New releases, recommendations',
            value: _settings!.pushNotifications,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(pushNotifications: v)),
          ),
          const SizedBox(height: 12),
          _toggleRow(
            icon: Icons.email_outlined,
            title: 'Email Notifications',
            subtitle: 'Weekly digests and updates',
            value: _settings!.emailNotifications,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(emailNotifications: v)),
          ),
        ],
      ),
    );
  }

  Widget _buildContentSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'CONTENT'),
          const SizedBox(height: 20),
          _toggleRow(
            icon: Icons.explicit_rounded,
            title: 'Explicit Content',
            subtitle: 'Allow songs with explicit lyrics',
            value: _settings!.showExplicitContent,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(showExplicitContent: v)),
          ),
          const SizedBox(height: 12),
          _navRow(
            icon: Icons.language_rounded,
            title: 'Language',
            value: _settings!.language,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStorageSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'DATA & STORAGE'),
          const SizedBox(height: 20),
          _toggleRow(
            icon: Icons.wifi_rounded,
            title: 'Download over Wi-Fi only',
            subtitle: 'Save mobile data',
            value: _settings!.downloadOverWifiOnly,
            onChanged: (v) =>
                _updateSetting((s) => s.copyWith(downloadOverWifiOnly: v)),
          ),
          const SizedBox(height: 12),
          _navRow(
            icon: Icons.storage_rounded,
            title: 'Storage',
            value: '2.4 GB used',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _navRow(
            icon: Icons.delete_sweep_outlined,
            title: 'Clear Cache',
            value: '156 MB',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'ABOUT'),
          const SizedBox(height: 20),
          _navRow(
            icon: Icons.info_outline_rounded,
            title: 'Version',
            value: '1.0.0',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _navRow(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            value: '',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _navRow(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            value: '',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return ResponsiveScale(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Logged out (demo)',
              style: GoogleFonts.inter(color: AppColors.onSurface),
            ),
            backgroundColor: AppColors.surfaceContainerHigh,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.error.withValues(alpha: 0.1),
          border: Border.all(
            color: AppColors.error.withValues(alpha: 0.2),
          ),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.logout_rounded,
                  size: 20, color: AppColors.error),
              const SizedBox(width: 10),
              Text(
                'Log Out',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════
  // REUSABLE ROW WIDGETS
  // ════════════════════════════════════════════════════════════════

  Widget _toggleRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeTrackColor: AppColors.primary.withValues(alpha: 0.35),
          activeThumbColor: AppColors.primary,
          inactiveThumbColor: AppColors.onSurfaceVariant,
          inactiveTrackColor: AppColors.surfaceContainerHigh,
        ),
      ],
    );
  }

  Widget _navRow({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return ResponsiveScale(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.1),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurface,
              ),
            ),
          ),
          if (value.isNotEmpty)
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.onSurfaceVariant,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _staggeredItem(int index, Widget child) {
    return AnimatedBuilder(
      animation: _fadeCtrl,
      builder: (context, widget) {
        final double delay = index * 0.05; // Slightly faster stagger
        final double start = delay.clamp(0.0, 1.0);
        final double end = (delay + 0.4).clamp(0.0, 1.0);

        final animation = CurvedAnimation(
          parent: _fadeCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        );

        return FadeTransition(
          opacity: animation,
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - animation.value)),
            child: Transform.scale(
              scale: 0.97 + (0.03 * animation.value),
              child: child,
            ),
          ),
        );
      },
    );
  }

  Widget _sliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 54),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4,
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 8),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.surfaceContainerHighest,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.15),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: (max - min).round(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
