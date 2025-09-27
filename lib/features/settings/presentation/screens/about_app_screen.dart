import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = Theme.of(context); // Get the current theme

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        // Style is now controlled by AppBarTheme
        title: const Text('About App'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // App Icon
              Icon(
                Icons.directions_car,
                color: theme.primaryColor,
                size: screenWidth * 0.25,
              ),
              SizedBox(height: screenHeight * 0.03),

              // App Name
              Text(
                'CarWise',
                style: TextStyle(
                  color: theme.colorScheme.onSurface,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'SpaceGrotesk',
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // App Version
              Text(
                'Version 1.0.0',
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: screenHeight * 0.04),

              // App Description
              Text(
                'CarWise is your smart vehicle companion, providing real-time OBD-II diagnostics, live data monitoring, and intelligent feedback to keep your car in its best condition.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                  fontSize: 15,
                  height: 1.5, // for better line spacing
                ),
              ),
              SizedBox(height: screenHeight * 0.1),
            ],
          ),
        ),
      ),
    );
  }
}