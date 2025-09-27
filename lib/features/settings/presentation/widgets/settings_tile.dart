import 'package:flutter/material.dart';
import 'package:obd_flutter_app/core/theme/app_colors.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isDestructive;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // --- START OF CHANGES ---
    // Get colors dynamically from the current theme
    final theme = Theme.of(context);
    final titleColor = isDestructive ? AppColors.error : theme.colorScheme.onSurface;
    final iconColor = isDestructive ? AppColors.error : theme.primaryColor;
    final iconBackgroundColor = iconColor.withOpacity(0.1);
    // --- END OF CHANGES ---

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(screenWidth * 0.03),
      child: Container(
        padding: EdgeInsets.symmetric(
            vertical: screenWidth * 0.035, horizontal: screenWidth * 0.04),
        decoration: BoxDecoration(
          // Get card color from theme
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(screenWidth * 0.03),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(screenWidth * 0.02),
              decoration: BoxDecoration(
                color: iconBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: screenWidth * 0.055),
            ),
            SizedBox(width: screenWidth * 0.04),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: screenWidth * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}