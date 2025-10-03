void main() {
  group('HomeView', () {
    testWidgets('should display user list', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestWidgetWrapper(
          child: ChangeNotifierProvider(
            create: (context) => HomeController(HomeState.initial()),
            child: const HomeView(),
          ),
        ),
      );

      expect(find.text('Gestión de Usuarios'), findsOneWidget);
      expect(find.byType(BuildUserListWidget), findsOneWidget);
    });

    testWidgets('should show search field', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestWidgetWrapper(
          child: ChangeNotifierProvider(
            create: (context) => HomeController(HomeState.initial()),
            child: const HomeView(),
          ),
        ),
      );

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Buscar por nombre...'), findsOneWidget);
    });

    testWidgets('should navigate to create view on FAB tap',
        (WidgetTester tester) async {
      final mockRouter = MockGoRouter();

      await tester.pumpWidget(
        TestWidgetWrapper(
          goRouter: mockRouter,
          child: ChangeNotifierProvider(
            create: (context) => HomeController(HomeState.initial()),
            child: const HomeView(),
          ),
        ),
      );

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      verify(mockRouter.pushNamed('create')).called(1);
    });
  });
}
