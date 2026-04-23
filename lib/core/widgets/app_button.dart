import 'package:flutter/material.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

enum AppButtonVariant { primary, secondary, outline, ghost, danger }
enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isLoading;
  final bool isFullWidth;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.prefixIcon,
    this.suffixIcon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = _resolveColors();
    final (hPad, vPad, textStyle) = _resolveSize();

    Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(fg),
            ),
          )
        else ...[
          if (prefixIcon != null) ...[
            prefixIcon!,
            const SizedBox(width: 8),
          ],
          Text(label, style: textStyle.copyWith(color: fg)),
          if (suffixIcon != null) ...[
            const SizedBox(width: 8),
            suffixIcon!,
          ],
        ],
      ],
    );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      side: border != null ? BorderSide(color: border) : BorderSide.none,
    );

    if (variant == AppButtonVariant.ghost || variant == AppButtonVariant.outline) {
      return SizedBox(
        width: isFullWidth ? double.infinity : null,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: fg,
            backgroundColor: bg,
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            shape: shape,
            side: border != null ? BorderSide(color: border) : BorderSide.none,
          ),
          child: content,
        ),
      );
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
          shape: shape,
          elevation: 0,
        ),
        child: content,
      ),
    );
  }

  (Color, Color, Color?) _resolveColors() {
    return switch (variant) {
      AppButtonVariant.primary => (AppColors.primary, AppColors.white, null),
      AppButtonVariant.secondary => (AppColors.secondary, AppColors.white, null),
      AppButtonVariant.outline => (Colors.transparent, AppColors.primary, AppColors.primary),
      AppButtonVariant.ghost => (Colors.transparent, AppColors.primary, null),
      AppButtonVariant.danger => (AppColors.error, AppColors.white, null),
    };
  }

  (double, double, TextStyle) _resolveSize() {
    return switch (size) {
      AppButtonSize.small => (12.0, 8.0, AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
      AppButtonSize.medium => (24.0, 12.0, AppTextStyles.button),
      AppButtonSize.large => (32.0, 16.0, AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
    };
  }
}

/// Icon-only circular button
class AppIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;
  final bool outlined;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size = 40,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: backgroundColor ?? (outlined ? Colors.transparent : AppColors.primary.withOpacity(0.1)),
        shape: outlined
            ? CircleBorder(side: BorderSide(color: iconColor ?? AppColors.primary))
            : const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Center(
            child: IconTheme(
              data: IconThemeData(color: iconColor ?? AppColors.primary, size: size * 0.45),
              child: icon,
            ),
          ),
        ),
      ),
    );
  }
}
