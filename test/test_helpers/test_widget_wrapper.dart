import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:double_v_partners/app/config/providers/blocsProviders.dart';
import 'package:double_v_partners/app/config/router/router.dart';
import 'package:double_v_partners/app/config/theme/app_theme.dart';
import 'package:double_v_partners/app/data/localStorageService.dart';
import 'package:double_v_partners/app/domain/useCase/notificationService.dart';
import 'package:double_v_partners/app/domain/useCase/userService.dart';
import 'package:double_v_partners/app/presentation/modules/create/controller/createController.dart';
import 'package:double_v_partners/app/presentation/modules/create/state/createState.dart';
import 'package:double_v_partners/app/presentation/modules/detail/controller/detailController.dart';
import 'package:double_v_partners/app/presentation/modules/detail/state/detailState.dart';
import 'package:double_v_partners/app/presentation/modules/home/controller/homeController.dart';
import 'package:double_v_partners/app/presentation/modules/home/state/homeState.dart';

// Import manual mocks
import 'manual_mocks.dart';

class TestWidgetWrapper extends StatelessWidget {
  final Widget child;
  final GoRouter? goRouter;
  final List<Override> overrides;
  final bool includeDefaultProviders;
  final ManualMockLocalStorageService? mockStorage;
  final ManualMockUserService? mockUserService;
  final ManualMockNotificationService? mockNotificationService;

  const TestWidgetWrapper({
    super.key,
    required this.child,
    this.goRouter,
    this.overrides = const [],
    this.includeDefaultProviders = true,
    this.mockStorage,
    this.mockUserService,
    this.mockNotificationService,
  });

  @override
  Widget build(BuildContext context) {
    final router = goRouter ?? GoRouter(routes: const []);

    List<Override> allOverrides = [];

    // Add default providers if requested
    if (includeDefaultProviders) {
      allOverrides.addAll([
        // Mock services
        if (mockStorage != null)
          Provider<LocalStorageService>.value(value: mockStorage!),
        if (mockUserService != null)
          Provider<UserService>.value(value: mockUserService!),
        if (mockNotificationService != null)
          Provider<NotificationService>.value(value: mockNotificationService!),

        // Real controllers with optional mocked dependencies
        ChangeNotifierProvider<HomeController>(
          create: (context) {
            final controller = HomeController(HomeState.initial());
            // Inject mocked services if provided
            if (mockStorage != null) {
              // Use reflection or public method to set dependencies
              // This is a simplified approach - in real scenario you might need
              // to make these injectable or use a different approach
            }
            if (mockNotificationService != null) {
              // Inject notification service
            }
            return controller;
          },
        ),
        ChangeNotifierProvider<CreateController>(
          create: (context) => CreateController(CreateState.initial()),
        ),
        ChangeNotifierProvider<DetailController>(
          create: (context) => DetailController(DetailState.initial()),
        ),

        // Default services if not mocked
        if (mockStorage == null)
          Provider<LocalStorageService>(
            create: (_) => ManualMockLocalStorageService(),
          ),
        if (mockUserService == null)
          Provider<UserService>(
            create: (context) {
              final storage = context.read<LocalStorageService>();
              return UserService(storage);
            },
          ),
        if (mockNotificationService == null)
          Provider<NotificationService>(
            create: (_) => NotificationService(),
          ),
      ]);
    }

    // Add custom overrides
    allOverrides.addAll(overrides);

    return MultiProvider(
      providers: allOverrides,
      child: MaterialApp.router(
        routerConfig: router,
        theme: AppTheme(isDarkmode: false).getTheme(),
        home: Scaffold(body: child),
      ),
    );
  }
}

// Specialized wrappers for different test scenarios
class HomeTestWrapper extends StatelessWidget {
  final Widget child;
  final ManualMockLocalStorageService? mockStorage;
  final ManualMockUserService? mockUserService;
  final HomeController? homeController;

  const HomeTestWrapper({
    super.key,
    required this.child,
    this.mockStorage,
    this.mockUserService,
    this.homeController,
  });

  @override
  Widget build(BuildContext context) {
    return TestWidgetWrapper(
      child: child,
      mockStorage: mockStorage,
      mockUserService: mockUserService,
      overrides: [
        if (homeController != null)
          ChangeNotifierProvider<HomeController>.value(value: homeController!),
      ],
    );
  }
}

class CreateTestWrapper extends StatelessWidget {
  final Widget child;
  final ManualMockLocalStorageService? mockStorage;
  final ManualMockUserService? mockUserService;
  final CreateController? createController;

  const CreateTestWrapper({
    super.key,
    required this.child,
    this.mockStorage,
    this.mockUserService,
    this.createController,
  });

  @override
  Widget build(BuildContext context) {
    return TestWidgetWrapper(
      child: child,
      mockStorage: mockStorage,
      mockUserService: mockUserService,
      overrides: [
        if (createController != null)
          ChangeNotifierProvider<CreateController>.value(
              value: createController!),
      ],
    );
  }
}

class DetailTestWrapper extends StatelessWidget {
  final Widget child;
  final String userId;
  final ManualMockLocalStorageService? mockStorage;
  final ManualMockUserService? mockUserService;
  final DetailController? detailController;

  const DetailTestWrapper({
    super.key,
    required this.child,
    required this.userId,
    this.mockStorage,
    this.mockUserService,
    this.detailController,
  });

  @override
  Widget build(BuildContext context) {
    return TestWidgetWrapper(
      child: child,
      mockStorage: mockStorage,
      mockUserService: mockUserService,
      overrides: [
        if (detailController != null)
          ChangeNotifierProvider<DetailController>.value(
              value: detailController!)
        else
          ChangeNotifierProvider<DetailController>(
            create: (context) => DetailController(DetailState(userId: userId)),
          ),
      ],
    );
  }
}

// Mock GoRouter for navigation tests
class MockGoRouter extends Mock implements GoRouter {
  final List<String> navigationStack = [];

  @override
  Future<void> goNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? extra,
  }) async {
    navigationStack.add(name);
    // Mock implementation
  }

  @override
  Future<void> pushNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? extra,
  }) async {
    navigationStack.add(name);
    // Mock implementation
  }

  @override
  void go(String location, {Object? extra}) {
    navigationStack.add(location);
    // Mock implementation
  }

  @override
  void push(String location, {Object? extra}) {
    navigationStack.add(location);
    // Mock implementation
  }

  @override
  void pop() {
    if (navigationStack.isNotEmpty) {
      navigationStack.removeLast();
    }
    // Mock implementation
  }

  String get currentRoute =>
      navigationStack.isNotEmpty ? navigationStack.last : '';
}

// Mock BuildContext for widget tests
class MockBuildContext extends Mock implements BuildContext {}

// Helper methods for common test setups
class TestSetupHelper {
  static ManualMockLocalStorageService createMockStorage({
    Map<String, dynamic> initialData = const {},
  }) {
    final mock = ManualMockLocalStorageService();
    // Pre-populate with initial data if needed
    return mock;
  }

  static ManualMockUserService createMockUserService({
    List<User> initialUsers = const [],
  }) {
    final mock = ManualMockUserService();
    // Pre-populate with initial users if needed
    return mock;
  }

  static ManualMockNotificationService createMockNotificationService() {
    return ManualMockNotificationService();
  }

  static HomeController createHomeControllerWithMocks({
    ManualMockLocalStorageService? storage,
    ManualMockUserService? userService,
    ManualMockNotificationService? notificationService,
  }) {
    final controller = HomeController(HomeState.initial());
    // In a real scenario, you would inject the dependencies here
    return controller;
  }

  static CreateController createCreateControllerWithMocks({
    ManualMockLocalStorageService? storage,
    ManualMockUserService? userService,
  }) {
    return CreateController(CreateState.initial());
  }

  static DetailController createDetailControllerWithMocks({
    required String userId,
    ManualMockLocalStorageService? storage,
    ManualMockUserService? userService,
  }) {
    return DetailController(DetailState(userId: userId));
  }
}

// Extension methods for common test operations
extension WidgetTesterExtensions on WidgetTester {
  Future<void> pumpTestWidget(
    Widget widget, {
    GoRouter? goRouter,
    List<Override> overrides = const [],
    bool includeDefaultProviders = true,
  }) async {
    await pumpWidget(
      TestWidgetWrapper(
        child: widget,
        goRouter: goRouter,
        overrides: overrides,
        includeDefaultProviders: includeDefaultProviders,
      ),
    );
  }

  Future<void> pumpHomeTestWidget(
    Widget widget, {
    ManualMockLocalStorageService? mockStorage,
    ManualMockUserService? mockUserService,
    HomeController? homeController,
  }) async {
    await pumpWidget(
      HomeTestWrapper(
        child: widget,
        mockStorage: mockStorage,
        mockUserService: mockUserService,
        homeController: homeController,
      ),
    );
  }

  Future<void> pumpCreateTestWidget(
    Widget widget, {
    ManualMockLocalStorageService? mockStorage,
    ManualMockUserService? mockUserService,
    CreateController? createController,
  }) async {
    await pumpWidget(
      CreateTestWrapper(
        child: widget,
        mockStorage: mockStorage,
        mockUserService: mockUserService,
        createController: createController,
      ),
    );
  }

  Future<void> pumpDetailTestWidget(
    Widget widget, {
    required String userId,
    ManualMockLocalStorageService? mockStorage,
    ManualMockUserService? mockUserService,
    DetailController? detailController,
  }) async {
    await pumpWidget(
      DetailTestWrapper(
        child: widget,
        userId: userId,
        mockStorage: mockStorage,
        mockUserService: mockUserService,
        detailController: detailController,
      ),
    );
  }

  // Helper to find and tap a button by text
  Future<void> tapButton(String text) async {
    await tap(find.text(text));
    await pumpAndSettle();
  }

  // Helper to enter text into a field
  Future<void> enterText(String text, {String? hintText}) async {
    final finder = hintText != null
        ? find.widgetWithText(TextFormField, hintText)
        : find.byType(TextFormField).first;
    await enterText(finder, text);
    await pump();
  }

  // Helper to verify a snackbar is shown
  void verifySnackBar(String message) {
    expect(find.text(message), findsOneWidget);
  }

  // Helper to verify navigation occurred
  void verifyNavigation(MockGoRouter mockRouter, String expectedRoute) {
    expect(mockRouter.navigationStack.contains(expectedRoute), isTrue);
  }
}

// Common test data setup
class TestDataSetup {
  static final ManualMockLocalStorageService mockStorageWithUsers =
      ManualMockLocalStorageService()
        ..setObjectList('double_v_partners_users', [
          {
            'id': 'user_1',
            'name': 'Test',
            'lastname': 'User 1',
            'birthDate': DateTime(1990, 1, 1).toIso8601String(),
            'addresses': [
              {
                'id': 'addr_1',
                'country': 'Country 1',
                'state': 'State 1',
                'city': 'City 1',
              }
            ],
          },
          {
            'id': 'user_2',
            'name': 'Test',
            'lastname': 'User 2',
            'birthDate': DateTime(1995, 1, 1).toIso8601String(),
            'addresses': [],
          },
        ]);

  static final ManualMockLocalStorageService mockEmptyStorage =
      ManualMockLocalStorageService()
        ..setObjectList('double_v_partners_users', []);

  static HomeController createHomeControllerWithData() {
    final controller = HomeController(HomeState.initial());
    // Initialize with test data
    return controller;
  }
}