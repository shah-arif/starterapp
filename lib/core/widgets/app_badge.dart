import 'package:flutter/material.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

enum AppBadgeVariant { primary, success, error, warning, info, neutral }

/// Small status badge
class AppBadge extends StatelessWidget {
  final String label;
  final AppBadgeVariant variant;
  final bool dot;

  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.primary,
    this.dot = false,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _resolveColors();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTextStyles.caption.copyWith(color: fg, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  (Color, Color) _resolveColors() {
    return switch (variant) {
      AppBadgeVariant.primary => (AppColors.primary.withOpacity(0.12), AppColors.primary),
      AppBadgeVariant.success => (AppColors.success.withOpacity(0.12), AppColors.success),
      AppBadgeVariant.error => (AppColors.error.withOpacity(0.12), AppColors.error),
      AppBadgeVariant.warning => (AppColors.warning.withOpacity(0.12), AppColors.warning),
      AppBadgeVariant.info => (AppColors.info.withOpacity(0.12), AppColors.info),
      AppBadgeVariant.neutral => (AppColors.grey200, AppColors.grey700),
    };
  }
}

/// Notification count badge
class AppCountBadge extends StatelessWidget {
  final Widget child;
  final int count;
  final bool visible;

  const AppCountBadge({
    super.key,
    required this.child,
    required this.count,
    this.visible = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (visible && count > 0)
          Positioned(
            top: -4,
            right: -4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                count > 99 ? '99+' : '$count',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}

/// Selectable filter chip
class AppFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final Widget? avatar;

  const AppFilterChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(
          color: selected ? AppColors.primary : AppColors.grey600,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: selected,
      onSelected: onSelected,
      avatar: avatar,
      selectedColor: AppColors.primary.withOpacity(0.12),
      backgroundColor: AppColors.grey100,
      checkmarkColor: AppColors.primary,
      side: BorderSide(
        color: selected ? AppColors.primary : Colors.transparent,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      showCheckmark: false,
    );
  }
}

/// Scrollable chip row
class AppChipRow extends StatelessWidget {
  final List<String> options;
  final String? selected;
  final ValueChanged<String>? onSelected;

  const AppChipRow({
    super.key,
    required this.options,
    this.selected,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => AppFilterChip(
          label: options[i],
          selected: options[i] == selected,
          onSelected: (_) => onSelected?.call(options[i]),
        ),
      ),
    );
  }
}
