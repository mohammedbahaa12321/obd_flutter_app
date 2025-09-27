import 'package:flutter/material.dart';
import 'package:obd_flutter_app/core/theme/app_colors.dart';

class DataCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final Color iconColor;

  const DataCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    this.iconColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context); // Get the current theme

    return Card(
      // The color will now come from CardTheme in app_theme.dart
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.08)),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon,
                    color: iconColor, size: screenWidth * 0.075),
                SizedBox(width: screenWidth * 0.02),
                Text(
                  title,
                  style: TextStyle(
                    // Use theme-aware color
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.01),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    // Use theme-aware color
                    color: theme.colorScheme.onSurface,
                    fontSize: screenWidth * 0.08,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: screenWidth * 0.01),
                Text(
                  unit,
                  style: TextStyle(
                    // Use theme-aware color
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                    fontSize: screenWidth * 0.04,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}