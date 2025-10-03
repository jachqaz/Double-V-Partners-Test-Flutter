import 'package:flutter_test/flutter_test.dart';
import 'package:double_v_partners/app/domain/useCase/notificationService.dart';

void main() {
  group('NotificationService', () {
    late NotificationService notificationService;

    setUp(() {
      notificationService = NotificationService();
    });

    test('should be singleton', () {
      // Act
      final instance1 = NotificationService();
      final instance2 = NotificationService();

      // Assert
      expect(instance1, same(instance2));
    });

    test('should notify listeners when user is created', () {
      // Arrange
      var notified = false;
      notificationService.addListener(() {
        notified = true;
      });

      // Act
      notificationService.notifyUserCreated();

      // Assert
      expect(notified, isTrue);
    });

    test('should notify listeners when user is updated', () {
      // Arrange
      var notified = false;
      notificationService.addListener(() {
        notified = true;
      });

      // Act
      notificationService.notifyUserUpdated();

      // Assert
      expect(notified, isTrue);
    });

    test('should notify listeners when user is deleted', () {
      // Arrange
      var notified = false;
      notificationService.addListener(() {
        notified = true;
      });

      // Act
      notificationService.notifyUserDeleted();

      // Assert
      expect(notified, isTrue);
    });

    test('should notify listeners when data changes', () {
      // Arrange
      var notified = false;
      notificationService.addListener(() {
        notified = true;
      });

      // Act
      notificationService.notifyDataChanged();

      // Assert
      expect(notified, isTrue);
    });

    test('should remove listeners correctly', () {
      // Arrange
      var notified = false;
      void listener() {
        notified = true;
      }

      notificationService.addListener(listener);

      // Act
      notificationService.removeListener(listener);
      notificationService.notifyUserCreated();

      // Assert
      expect(notified, isFalse);
    });

    test('should handle multiple listeners', () {
      // Arrange
      var listener1Called = false;
      var listener2Called = false;

      notificationService.addListener(() {
        listener1Called = true;
      });
      notificationService.addListener(() {
        listener2Called = true;
      });

      // Act
      notificationService.notifyUserCreated();

      // Assert
      expect(listener1Called, isTrue);
      expect(listener2Called, isTrue);
    });
  });
}