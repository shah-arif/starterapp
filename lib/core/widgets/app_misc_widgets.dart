import 'package:flutter/material.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

/// User avatar with fallback initials
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double size;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final Widget? badge;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = 44,
    this.backgroundColor,
    this.onTap,
    this.badge,
  });

  String get _initials {
    if (name == null || name!.isEmpty) return '?';
    final parts = name!.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? AppColors.primary.withOpacity(0.15),
        image: imageUrl != null
            ? DecorationImage(image: NetworkImage(imageUrl!), fit: BoxFit.cover)
            : null,
      ),
      child: imageUrl == null
          ? Center(
              child: Text(
                _initials,
                style: TextStyle(
                  fontSize: size * 0.35,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            )
          : null,
    );

    if (badge != null) {
      avatar = Stack(
        children: [
          avatar,
          Positioned(right: 0, bottom: 0, child: badge!),
        ],
      );
    }

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: avatar);
    }

    return avatar;
  }
}

/// Avatar row (stacked avatars for groups)
class AppAvatarGroup extends StatelessWidget {
  final List<String?> imageUrls;
  final List<String?> names;
  final double size;
  final int maxVisible;

  const AppAvatarGroup({
    super.key,
    required this.imageUrls,
    this.names = const [],
    this.size = 32,
    this.maxVisible = 4,
  });

  @override
  Widget build(BuildContext context) {
    final visibleCount = imageUrls.length.clamp(0, maxVisible);
    final remaining = imageUrls.length - maxVisible;

    return SizedBox(
      height: size,
      width: size + (visibleCount - 1) * (size * 0.65) + (remaining > 0 ? size * 0.65 : 0),
      child: Stack(
        children: [
          ...List.generate(visibleCount, (i) => Positioned(
            left: i * (size * 0.65),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: AppAvatar(
                imageUrl: imageUrls[i],
                name: names.length > i ? names[i] : null,
                size: size,
              ),
            ),
          )),
          if (remaining > 0)
            Positioned(
              left: visibleCount * (size * 0.65),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.grey300,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: Center(
                  child: Text(
                    '+$remaining',
                    style: TextStyle(
                      fontSize: size * 0.28,
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Section divider with optional label
class AppDivider extends StatelessWidget {
  final String? label;
  final double thickness;
  final Color? color;

  const AppDivider({super.key, this.label, this.thickness = 1, this.color});

  @override
  Widget build(BuildContext context) {
    if (label == null) {
      return Divider(thickness: thickness, color: color ?? AppColors.grey200);
    }
    return Row(
      children: [
        Expanded(child: Divider(thickness: thickness, color: color ?? AppColors.grey200)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label!, style: AppTextStyles.caption.copyWith(color: AppColors.grey500)),
        ),
        Expanded(child: Divider(thickness: thickness, color: color ?? AppColors.grey200)),
      ],
    );
  }
}

/// Progress indicator with label
class AppProgressBar extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final String? label;
  final String? trailing;
  final Color? color;
  final double height;

  const AppProgressBar({
    super.key,
    required this.value,
    this.label,
    this.trailing,
    this.color,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null || trailing != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (label != null)
                Text(label!, style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey600)),
              if (trailing != null)
                Text(trailing!, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        if (label != null || trailing != null) const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: height,
            backgroundColor: AppColors.grey200,
            valueColor: AlwaysStoppedAnimation(color ?? AppColors.primary),
          ),
        ),
      ],
    );
  }
}

/// Toggle / switch row
class AppSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? leading;

  const AppSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    this.onChanged,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (leading != null) ...[leading!, const SizedBox(width: 12)],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),
              if (subtitle != null)
                Text(subtitle!, style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey500)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primary,
        ),
      ],
    );
  }
}

/// Key-value info row
class AppInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Widget? valueWidget;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;

  const AppInfoRow({
    super.key,
    required this.label,
    this.value = '',
    this.valueWidget,
    this.labelStyle,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: labelStyle ?? AppTextStyles.bodySmall.copyWith(color: AppColors.grey500),
          ),
        ),
        Expanded(
          flex: 3,
          child: valueWidget ??
              Text(
                value,
                style: valueStyle ?? AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500),
                textAlign: TextAlign.end,
              ),
        ),
      ],
    );
  }
}

/// Step indicator
class AppStepIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final Color? activeColor;

  const AppStepIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = activeColor ?? AppColors.primary;
    return Row(
      children: List.generate(totalSteps * 2 - 1, (i) {
        if (i.isOdd) {
          return Expanded(
            child: Container(
              height: 2,
              color: (i ~/ 2) < currentStep - 1 ? color : AppColors.grey300,
            ),
          );
        }
        final step = i ~/ 2;
        final isDone = step < currentStep - 1;
        final isActive = step == currentStep - 1;
        return AnimatedContainer(
          duration: AppConstants.animationMedium,
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDone || isActive ? color : AppColors.grey200,
            border: isActive ? Border.all(color: color.withOpacity(0.3), width: 3) : null,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check_rounded, size: 14, color: AppColors.white)
                : Text(
                    '${step + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isActive ? AppColors.white : AppColors.grey500,
                    ),
                  ),
          ),
        );
      }),
    );
  }
}

/// App section header with optional action
class AppSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? trailing;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.h6),
        if (trailing != null)
          trailing!
        else if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel!,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

/// Animated counter number
class AppAnimatedCounter extends StatelessWidget {
  final int value;
  final TextStyle? style;
  final String? prefix;
  final String? suffix;

  const AppAnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.prefix,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: AppConstants.animationLong,
      curve: Curves.easeOut,
      builder: (_, val, __) => Text(
        '${prefix ?? ''}$val${suffix ?? ''}',
        style: style ?? AppTextStyles.h4,
      ),
    );
  }
}
