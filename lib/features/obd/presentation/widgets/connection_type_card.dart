import 'package:flutter/material.dart';

class ConnectionTypeCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const ConnectionTypeCard({
    super.key,
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = Theme.of(context); // Get the current theme

    // Colors now adapt to the current theme
    final cardColor =
    isSelected ? theme.primaryColor.withOpacity(0.2) : theme.cardColor;
    final borderColor = isSelected
        ? theme.primaryColor
        : theme.colorScheme.onSurface.withOpacity(0.2);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05, vertical: screenHeight * 0.03),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(screenWidth * 0.05),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? theme.primaryColor : theme.colorScheme.onSurface,
              size: screenWidth * 0.09,
            ),
            SizedBox(width: screenWidth * 0.04),
            Text(
              text,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}