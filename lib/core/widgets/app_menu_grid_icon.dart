import 'package:flutter/material.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

class AppMenuGridIcon extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const AppMenuGridIcon({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ),
    );
  }
}
