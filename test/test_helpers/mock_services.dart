import 'package:mockito/annotations.dart';
import 'package:double_v_partners/app/data/localStorageService.dart';
import 'package:double_v_partners/app/domain/useCase/notificationService.dart';
import 'package:double_v_partners/app/domain/useCase/userService.dart';

// Generate mocks with: flutter pub run build_runner build
@GenerateMocks([
  LocalStorageService,
  UserService,
  NotificationService,
])
import 'mock_services.mocks.dart';

// Export the generated mocks with clean names
export 'mock_services.mocks.dart'
    show MockLocalStorageService, MockUserService, MockNotificationService;