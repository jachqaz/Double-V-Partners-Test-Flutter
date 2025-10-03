// lib/app/data/services/notification_service.dart
import 'package:flutter/foundation.dart';

class NotificationService extends ChangeNotifier {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  void notifyUserCreated() {
    if (kDebugMode) {
      print('🔔 Notifying: User created');
    }
    notifyListeners();
  }

  void notifyUserUpdated() {
    if (kDebugMode) {
      print('🔔 Notifying: User updated');
    }
    notifyListeners();
  }

  void notifyUserDeleted() {
    if (kDebugMode) {
      print('🔔 Notifying: User deleted');
    }
    notifyListeners();
  }

  void notifyDataChanged() {
    if (kDebugMode) {
      print('🔔 Notifying: Data changed');
    }
    notifyListeners();
  }
}
