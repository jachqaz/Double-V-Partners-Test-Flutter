void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('User Management Flow', () {
    testWidgets('complete user creation and viewing flow',
        (WidgetTester tester) async {
      // 1. Navegar a Home
      await tester.pumpWidget(const BlocsProviders());
      expect(find.text('Gestión de Usuarios'), findsOneWidget);

      // 2. Navegar a Create View
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(find.text('Crear Nuevo Usuario'), findsOneWidget);

      // 3. Completar formulario
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Nombre'), 'Integration');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Apellido'), 'Test');

      // 4. Agregar dirección
      await tester.tap(find.text('Agregar Dirección'));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'País'), 'Testland');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Estado/Provincia'), 'Test State');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Ciudad'), 'Test City');

      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();

      // 5. Crear usuario
      await tester.tap(find.text('Crear Usuario'));
      await tester.pumpAndSettle();

      // 6. Verificar que aparece en la lista
      expect(find.text('Integration Test'), findsOneWidget);

      // 7. Navegar a detalles
      await tester.tap(find.text('Integration Test').first);
      await tester.pumpAndSettle();

      expect(find.text('Detalles del Usuario'), findsOneWidget);
    });
  });
}
