import 'package:flutter/material.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

/// Styled dropdown
class AppDropdown<T> extends StatelessWidget {
  final String? label;
  final String? hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? errorText;
  final Widget? prefixIcon;

  const AppDropdown({
    super.key,
    this.label,
    this.hint,
    this.value,
    required this.items,
    this.onChanged,
    this.errorText,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.grey700,
            ),
          ),
          const SizedBox(height: 6),
        ],
        DropdownButtonFormField<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          hint: hint != null
              ? Text(hint!, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey400))
              : null,
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey900),
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.grey500),
          decoration: InputDecoration(
            errorText: errorText,
            prefixIcon: prefixIcon,
            filled: true,
            fillColor: AppColors.grey50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }
}

/// Radio button group
class AppRadioGroup<T> extends StatelessWidget {
  final String? label;
  final List<AppRadioOption<T>> options;
  final T? value;
  final ValueChanged<T?>? onChanged;

  const AppRadioGroup({
    super.key,
    this.label,
    required this.options,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500, color: AppColors.grey700),
          ),
          const SizedBox(height: 8),
        ],
        ...options.map((option) => GestureDetector(
              onTap: () => onChanged?.call(option.value),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Radio<T>(
                        value: option.value,
                        groupValue: value,
                        onChanged: onChanged,
                        activeColor: AppColors.primary,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(option.label, style: AppTextStyles.bodyMedium),
                          if (option.subtitle != null)
                            Text(option.subtitle!, style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey500)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

class AppRadioOption<T> {
  final String label;
  final T value;
  final String? subtitle;

  const AppRadioOption({required this.label, required this.value, this.subtitle});
}

/// Checkbox with label
class AppCheckbox extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String? subtitle;

  const AppCheckbox({
    super.key,
    required this.label,
    required this.value,
    this.onChanged,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.bodyMedium),
                if (subtitle != null)
                  Text(subtitle!, style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Date picker field
class AppDateField extends StatelessWidget {
  final String? label;
  final String? hint;
  final DateTime? value;
  final ValueChanged<DateTime?>? onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? errorText;

  const AppDateField({
    super.key,
    this.label,
    this.hint,
    this.value,
    this.onChanged,
    this.firstDate,
    this.lastDate,
    this.errorText,
  });

  String _format(DateTime dt) =>
      '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime(2100),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500, color: AppColors.grey700),
          ),
          const SizedBox(height: 6),
        ],
        GestureDetector(
          onTap: () => _pick(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              border: errorText != null ? Border.all(color: AppColors.error) : null,
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.grey500),
                const SizedBox(width: 8),
                Text(
                  value != null ? _format(value!) : (hint ?? 'Select date'),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: value != null ? AppColors.grey900 : AppColors.grey400,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.grey500),
              ],
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(errorText!, style: AppTextStyles.caption.copyWith(color: AppColors.error)),
        ],
      ],
    );
  }
}

/// Amount / currency input
class AppAmountField extends StatelessWidget {
  final String? label;
  final String currency;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? errorText;

  const AppAmountField({
    super.key,
    this.label,
    this.currency = '৳',
    this.controller,
    this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500, color: AppColors.grey700),
          ),
          const SizedBox(height: 6),
        ],
        TextFormField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: onChanged,
          style: AppTextStyles.h5,
          decoration: InputDecoration(
            errorText: errorText,
            prefixText: '$currency ',
            prefixStyle: AppTextStyles.h5.copyWith(color: AppColors.primary),
            hintText: '0.00',
            hintStyle: AppTextStyles.h5.copyWith(color: AppColors.grey300),
            filled: true,
            fillColor: AppColors.grey50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }
}
