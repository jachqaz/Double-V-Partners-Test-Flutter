import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/foundation.dart';
import 'package:double_v_partners/app/presentation/global/state_notifier.dart';

// Test implementation of StateNotifier
class TestStateNotifier extends StateNotifier<String> {
  TestStateNotifier(super.state);

  void updateState(String newState) {
    state = newState;
  }

  void updateWithoutNotify(String newState) {
    onlyUpdate(newState);
  }
}

void main() {
  group('StateNotifier', () {
    late TestStateNotifier notifier;

    setUp(() {
      notifier = TestStateNotifier('initial');
    });

    test('should initialize with correct state', () {
      // Assert
      expect(notifier.state, 'initial');
      expect(notifier.oldState, 'initial');
      expect(notifier.mounted, isTrue);
    });

    test('should update state and notify listeners', () {
      // Arrange
      var notified = false;
      notifier.addListener(() {
        notified = true;
      });

      // Act
      notifier.updateState('updated');

      // Assert
      expect(notifier.state, 'updated');
      expect(notifier.oldState, 'initial');
      expect(notified, isTrue);
    });

    test('should update state without notifying', () {
      // Arrange
      var notified = false;
      notifier.addListener(() {
        notified = true;
      });

      // Act
      notifier.updateWithoutNotify('updated');

      // Assert
      expect(notifier.state, 'updated');
      expect(notifier.oldState, 'initial');
      expect(notified, isFalse); // No notification
    });

    test('should not update if state is the same', () {
      // Arrange
      var notificationCount = 0;
      notifier.addListener(() {
        notificationCount++;
      });

      // Act
      notifier.updateState('initial'); // Same state

      // Assert
      expect(notificationCount, 0); // No notification for same state
    });

    test('should handle multiple listeners', () {
      // Arrange
      var listener1Called = false;
      var listener2Called = false;

      notifier.addListener(() {
        listener1Called = true;
      });
      notifier.addListener(() {
        listener2Called = true;
      });

      // Act
      notifier.updateState('updated');

      // Assert
      expect(listener1Called, isTrue);
      expect(listener2Called, isTrue);
    });

    test('should remove listeners correctly', () {
      // Arrange
      var listenerCalled = false;
      void listener() {
        listenerCalled = true;
      }

      notifier.addListener(listener);

      // Act
      notifier.removeListener(listener);
      notifier.updateState('updated');

      // Assert
      expect(listenerCalled, isFalse);
    });

    test('should set mounted to false after dispose', () {
      // Act
      notifier.dispose();

      // Assert
      expect(notifier.mounted, isFalse);
    });

    test('should not notify after dispose', () {
      // Arrange
      var notified = false;
      notifier.addListener(() {
        notified = true;
      });

      // Act
      notifier.dispose();
      notifier.updateState('updated');

      // Assert
      expect(notified, isFalse);
    });

    test('should track state history correctly', () {
      // Act
      notifier.updateState('second');
      notifier.updateState('third');

      // Assert
      expect(notifier.state, 'third');
      expect(notifier.oldState, 'second');
    });
  });
}