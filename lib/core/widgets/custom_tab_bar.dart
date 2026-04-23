import 'package:flutter/material.dart';
import 'package:starterapp/core/theme/app_colors.dart';

class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  final List<CustomTab> tabs;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final EdgeInsets? padding;
  final double? height;

  const CustomTabBar({
    super.key,
    required this.controller,
    required this.tabs,
    this.selectedColor,
    this.unselectedColor,
    this.backgroundColor,
    this.indicatorColor,
    this.padding,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      padding: padding ?? const EdgeInsets.all(16),
      child: Container(
        height: height ?? 52,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.grey100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TabBar(
          controller: controller,
          indicator: BoxDecoration(
            color: indicatorColor ?? AppColors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: (selectedColor ?? AppColors.primary).withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          indicatorPadding: EdgeInsets.zero,
          dividerColor: Colors.transparent,
          labelColor: selectedColor ?? AppColors.primary,
          unselectedLabelColor: unselectedColor ?? AppColors.grey600,
          labelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          splashFactory: NoSplash.splashFactory,
          tabs: tabs.map((tab) => _CustomTabWidget(tab: tab)).toList(),
        ),
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight((height ?? 52) + (padding?.vertical ?? 32));
}

class _CustomTabWidget extends StatelessWidget {
  final CustomTab tab;

  const _CustomTabWidget({required this.tab});

  @override
  Widget build(BuildContext context) {
    return Tab(
      height: 44,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        // mainAxisSize: MainAxisSize.min,
        children: [
          if (tab.icon != null) ...[
            Icon(tab.icon, size: 20),
            if (tab.label != null) const SizedBox(width: 8),
          ],
          if (tab.label != null)
            Flexible(child: Text(tab.label!, overflow: TextOverflow.ellipsis)),
          if (tab.badge != null && tab.badge! > 0) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(minWidth: 18),
              child: Text(
                tab.badge! > 99 ? '99+' : '${tab.badge}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class CustomTab {
  final IconData? icon;
  final String? label;
  final int? badge;

  const CustomTab({this.icon, this.label, this.badge})
    : assert(
        icon != null || label != null,
        'Either icon or label must be provided',
      );
}
