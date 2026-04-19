import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';

class AppSpacing {
  AppSpacing._();

  static const double screenPadding = 24;
  static const double topBarHeight = 64;
  static const double cardRadius = 20;
  static const double controlRadius = 12;
}

/// Shared "Sonic Editorial" background with subtle radial glow.
class AppBackground extends StatelessWidget {
  final Widget child;
  final double glowAlpha;

  const AppBackground({
    super.key,
    required this.child,
    this.glowAlpha = 0.14,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -1.3),
                radius: 1.4,
                colors: [
                  AppColors.primaryContainer.withValues(alpha: glowAlpha),
                  AppColors.background,
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

/// Glassmorphism‑styled section card used across Profile & Settings.
/// Open/Closed principle: extend appearance via [child] without modifying
/// this widget itself.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppSpacing.cardRadius;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          width: double.infinity,
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// A wrapper that provides a subtle scale‑down effect on press.
/// This implements Emil Kowalski's "Buttons must feel responsive" principle.
class ResponsiveScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  final Duration duration;

  const ResponsiveScale({
    super.key,
    required this.child,
    this.onTap,
    this.scale = 0.97,
    this.duration = const Duration(milliseconds: 120),
  });

  @override
  State<ResponsiveScale> createState() => _ResponsiveScaleState();
}

class _ResponsiveScaleState extends State<ResponsiveScale>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.scale,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}

/// Consistent icon button hit target with press feedback.
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color color;
  final double size;
  final EdgeInsets padding;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.color = AppColors.onSurfaceVariant,
    this.size = 22,
    this.padding = const EdgeInsets.all(8),
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Icon(icon, color: color, size: size),
      ),
    );
  }
}

/// Section header with optional trailing action.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? trailing;
  final VoidCallback? onTrailingTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onTrailingTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
            color: AppColors.primary,
          ),
        ),
        if (trailing != null)
          ResponsiveScale(
            onTap: onTrailingTap,
            child: Text(
              trailing!,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// Shared top‑bar for inner screens (Profile, Edit Profile, Settings).
class ScreenTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final IconData leadingIcon;
  final List<Widget>? actions;

  const ScreenTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.leadingIcon = Icons.arrow_back_ios_new_rounded,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: SizedBox(
          height: AppSpacing.topBarHeight,
          child: Row(
            children: [
              IconButton(
                icon: Icon(leadingIcon, color: AppColors.primary, size: 22),
                onPressed: onBack ?? () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}

/// Shared bottom navigation bar used on Home and Now Playing.
class AppBottomNav extends StatelessWidget {
  final int activeIndex;
  final void Function(int index)? onTap;

  const AppBottomNav({
    super.key,
    required this.activeIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow.withValues(alpha: 0.7),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 40,
                offset: const Offset(0, -10),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _AppNavItem(
                  icon: Icons.home_rounded,
                  isActive: activeIndex == 0,
                  onTap: () => onTap?.call(0),
                ),
                _AppNavItem(
                  icon: Icons.search_rounded,
                  isActive: activeIndex == 1,
                  onTap: () => onTap?.call(1),
                ),
                _AppNavItem(
                  icon: Icons.explore_rounded,
                  isActive: activeIndex == 2,
                  onTap: () => onTap?.call(2),
                ),
                _AppNavItem(
                  icon: Icons.library_music_rounded,
                  isActive: activeIndex == 3,
                  onTap: () => onTap?.call(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppNavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback? onTap;

  const _AppNavItem({
    required this.icon,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? AppColors.primary : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.background : AppColors.onSurfaceVariant,
          size: 26,
        ),
      ),
    );
  }
}
