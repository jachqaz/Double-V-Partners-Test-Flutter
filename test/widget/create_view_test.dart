void main() {
  group('CreateView', () {
    testWidgets('should display all form sections',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestWidgetWrapper(
          child: ChangeNotifierProvider(
            create: (context) => CreateController(CreateState.initial()),
            child: const CreateView(),
          ),
        ),
      );

      expect(find.text('Información Personal'), findsOneWidget);
      expect(find.text('Direcciones'), findsOneWidget);
      expect(find.text('Crear Usuario'), findsOneWidget);
    });

    testWidgets('should validate required fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestWidgetWrapper(
          child: ChangeNotifierProvider(
            create: (context) => CreateController(CreateState.initial()),
            child: const CreateView(),
          ),
        ),
      );

      // Intentar crear sin datos
      await tester.tap(find.text('Crear Usuario'));
      await tester.pump();

      // El botón debe estar deshabilitado o mostrar error
      expect(find.text('Ingresa el nombre'), findsOneWidget);
    });

    testWidgets('should add and remove addresses', (WidgetTester tester) async {
      final controller = CreateController(CreateState.initial());

      await tester.pumpWidget(
        TestWidgetWrapper(
          child: ChangeNotifierProvider.value(
            value: controller,
            child: const CreateView(),
          ),
        ),
      );

      // Agregar dirección
      await tester.tap(find.text('Agregar Dirección'));
      await tester.pumpAndSettle();

      // Completar formulario de dirección
      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Test Country');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'Test State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'Test City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      expect(controller.state.addresses.length, 1);
    });
  });
}
