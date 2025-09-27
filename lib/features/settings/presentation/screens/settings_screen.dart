import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:obd_flutter_app/core/theme/app_colors.dart';
import 'package:obd_flutter_app/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:obd_flutter_app/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:obd_flutter_app/features/settings/presentation/cubit/notifications_cubit.dart';
import 'package:obd_flutter_app/features/settings/presentation/screens/about_app_screen.dart';
import 'package:obd_flutter_app/features/settings/presentation/widgets/settings_tile.dart';

import '../../../../core/theme/cubit/theme_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        child: ListView(
          children: [
            SizedBox(height: screenHeight * 0.02),
            SettingsTile(
              icon: Icons.person_outline,
              title: 'Profile & Account',
              trailing: Icon(Icons.arrow_forward_ios,
                  color: theme.colorScheme.onSurface.withOpacity(0.5), size: screenWidth * 0.04),
              onTap: () {},
            ),
            SizedBox(height: screenHeight * 0.015),
            BlocBuilder<NotificationsCubit, bool>(
              builder: (context, isEnabled) {
                return SettingsTile(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  trailing: Switch(
                    value: isEnabled,
                    onChanged: (newValue) {
                      context
                          .read<NotificationsCubit>()
                          .toggleNotifications(newValue);
                    },
                    activeColor: AppColors.primary,
                  ),
                );
              },
            ),
            SizedBox(height: screenHeight * 0.015),
            BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return SettingsTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  trailing: Switch(
                    value: themeMode == ThemeMode.dark,
                    onChanged: (isDark) {
                      context.read<ThemeCubit>().changeTheme(isDark);
                    },
                    activeColor: AppColors.primary,
                  ),
                );
              },
            ),
            SizedBox(height: screenHeight * 0.015),
            SettingsTile(
              icon: Icons.language,
              title: 'Language',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('English',
                      style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5))),
                  SizedBox(width: screenWidth * 0.02),
                  Icon(Icons.arrow_forward_ios,
                      color: theme.colorScheme.onSurface.withOpacity(0.5), size: screenWidth * 0.04),
                ],
              ),
              onTap: () {},
            ),
            SizedBox(height: screenHeight * 0.015),
            SettingsTile(
              icon: Icons.info_outline,
              title: 'About App',
              trailing: Icon(Icons.arrow_forward_ios,
                  color: theme.colorScheme.onSurface.withOpacity(0.5), size: screenWidth * 0.04),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const AboutAppScreen()),
                );
              },
            ),
            SizedBox(height: screenHeight * 0.03),
            SettingsTile(
              icon: Icons.logout,
              title: 'Log Out',
              isDestructive: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext dialogContext) {
                    return AlertDialog(
                      backgroundColor: theme.cardColor,
                      title: Text('Confirm Log Out', style: TextStyle(color: theme.colorScheme.onSurface)),
                      content: Text('Are you sure you want to log out?', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7))),
                      actions: <Widget>[
                        TextButton(
                          child: Text('Cancel', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7))),
                          onPressed: () {
                            Navigator.of(dialogContext).pop();
                          },
                        ),
                        TextButton(
                          child: const Text('Log Out',
                              style: TextStyle(color: AppColors.error)),
                          onPressed: () {
                            // --- START OF THE FINAL FIX ---
                            // 1. Sign out to update the app's logical state
                            context.read<AuthCubit>().signOut();

                            // 2. Navigate back to the AuthWrapper and clear the entire navigation history.
                            // This forces the app to re-evaluate the auth state from a clean slate.
                            Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (context) => const AuthWrapper()),
                                  (Route<dynamic> route) => false,
                            );
                            // --- END OF THE FINAL FIX ---
                          },
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            SizedBox(height: screenHeight * 0.02),
          ],
        ),
      ),
    );
  }
}