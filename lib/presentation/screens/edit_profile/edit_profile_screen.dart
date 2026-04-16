import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/user_profile.dart';
import '../../widgets/shared_widgets.dart';

class EditProfileScreen extends StatefulWidget {
  final UserProfile profile;
  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _bioCtrl;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;

  bool _isSaving = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.profile.displayName);
    _emailCtrl = TextEditingController(text: widget.profile.email);
    _bioCtrl = TextEditingController(text: widget.profile.bio);

    _nameCtrl.addListener(_onChange);
    _emailCtrl.addListener(_onChange);
    _bioCtrl.addListener(_onChange);

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  void _onChange() {
    final changed = _nameCtrl.text != widget.profile.displayName ||
        _emailCtrl.text != widget.profile.email ||
        _bioCtrl.text != widget.profile.bio;
    if (changed != _hasChanges) {
      setState(() => _hasChanges = changed);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _bioCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    final updated = widget.profile.copyWith(
      displayName: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      bio: _bioCtrl.text.trim(),
    );
    final result = await ServiceLocator.instance.updateUserProfile(updated);
    if (!mounted) return;
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Profile updated',
          style: GoogleFonts.inter(color: AppColors.onPrimary),
        ),
        backgroundColor: AppColors.primaryContainer,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
    Navigator.of(context).pop(result);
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
                    AppColors.primaryContainer.withValues(alpha: 0.14),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ),

          Column(
            children: [
              ScreenTopBar(
                title: 'Edit Profile',
                actions: [
                  // Save button
                  AnimatedOpacity(
                    opacity: _hasChanges ? 1.0 : 0.4,
                    duration: const Duration(milliseconds: 200),
                    child: ResponsiveScale(
                      onTap: _hasChanges && !_isSaving ? _save : null,
                      child: Container(
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: _hasChanges
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.primaryContainer,
                                  ],
                                )
                              : null,
                          color: _hasChanges
                              ? null
                              : AppColors.surfaceContainerHigh,
                        ),
                        child: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.onPrimary,
                                ),
                              )
                            : Text(
                                'Save',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: _hasChanges
                                      ? AppColors.onPrimary
                                      : AppColors.onSurfaceVariant,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnim,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
                  child: Column(
                    children: [
                      _staggeredItem(0, _buildAvatarEditor()),
                      const SizedBox(height: 32),
                      _staggeredItem(1, _buildFormFields()),
                    ],
                  ),
                ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarEditor() {
    return Column(
      children: [
        ResponsiveScale(
          onTap: () {}, // Trigger file picker in real app
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Glow ring
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
              ),
              // Avatar
              ClipOval(
                child: CachedNetworkImage(
                  imageUrl: widget.profile.avatarUrl,
                  width: 108,
                  height: 108,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 108,
                    height: 108,
                    color: AppColors.surfaceContainerHigh,
                  ),
                ),
              ),
              // Camera overlay
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryContainer],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    size: 18,
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Tap to change photo',
          style: GoogleFonts.inter(
            fontSize: 13,
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _staggeredItem(int index, Widget child) {
    return AnimatedBuilder(
      animation: _fadeCtrl,
      builder: (context, widget) {
        final double delay = index * 0.1;
        final double start = delay.clamp(0.0, 1.0);
        final double end = (delay + 0.5).clamp(0.0, 1.0);

        final animation = CurvedAnimation(
          parent: _fadeCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        );

        return FadeTransition(
          opacity: animation,
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - animation.value)),
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        _buildField(
          label: 'DISPLAY NAME',
          controller: _nameCtrl,
          icon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 20),
        _buildField(
          label: 'EMAIL',
          controller: _emailCtrl,
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        _buildField(
          label: 'BIO',
          controller: _bioCtrl,
          icon: Icons.edit_note_rounded,
          maxLines: 4,
        ),
      ],
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.onSurface,
              height: 1.5,
            ),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              filled: true,
              fillColor: AppColors.surfaceContainerLowest.withValues(alpha: 0.5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.outlineVariant.withValues(alpha: 0.2),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.outlineVariant.withValues(alpha: 0.2),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
