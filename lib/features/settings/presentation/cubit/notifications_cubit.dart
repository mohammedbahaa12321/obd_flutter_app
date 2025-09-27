import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationsCubit extends Cubit<bool> {
  final SharedPreferences prefs;

  // The initial state will be 'true' (notifications enabled by default)
  NotificationsCubit({required this.prefs}) : super(true) {
    _loadNotificationSetting();
  }

  static const String _notificationsKey = 'notificationsEnabled';

  // Load the saved setting from memory when the cubit is created
  void _loadNotificationSetting() {
    final isEnabled = prefs.getBool(_notificationsKey) ?? true; // Default to true
    emit(isEnabled);
  }

  // Toggle the setting and save the new value
  void toggleNotifications(bool isEnabled) async {
    await prefs.setBool(_notificationsKey, isEnabled);
    emit(isEnabled);
  }
}