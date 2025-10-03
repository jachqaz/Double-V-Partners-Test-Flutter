import 'package:double_v_partners/app/presentation/modules/create/views/widgets/personalInfoSection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('PersonalInfoSection', () {
    testWidgets('should display all form fields', (WidgetTester tester) async {
      // Arrange
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Información Personal'), findsOneWidget);
      expect(find.text('Nombre'), findsOneWidget);
      expect(find.text('Apellido'), findsOneWidget);
      expect(find.text('Fecha de Nacimiento'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(3));
    });

    testWidgets('should call onValidateForm when text changes',
        (WidgetTester tester) async {
      // Arrange
      var validateFormCalled = false;
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {
          validateFormCalled = true;
        },
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'Nombre'), 'John');
      await tester.pump();

      // Assert
      expect(validateFormCalled, isTrue);
    });

    testWidgets('should call onSelectDate when date field is tapped',
        (WidgetTester tester) async {
      // Arrange
      var selectDateCalled = false;
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {
          selectDateCalled = true;
        },
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      await tester
          .tap(find.widgetWithText(TextFormField, 'Fecha de Nacimiento'));
      await tester.pump();

      // Assert
      expect(selectDateCalled, isTrue);
    });

    testWidgets('should display pre-filled data from controllers',
        (WidgetTester tester) async {
      // Arrange
      final nameController = TextEditingController(text: 'John');
      final lastnameController = TextEditingController(text: 'Doe');
      final birthDateController = TextEditingController(text: '15/5/1990');

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('John'), findsOneWidget);
      expect(find.text('Doe'), findsOneWidget);
      expect(find.text('15/5/1990'), findsOneWidget);
    });

    testWidgets('should have correct validators', (WidgetTester tester) async {
      // Arrange
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Test name validator
      final nameField = find.widgetWithText(TextFormField, 'Nombre');
      await tester.enterText(nameField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Ingresa el nombre'), findsOneWidget);

      // Test lastname validator
      final lastnameField = find.widgetWithText(TextFormField, 'Apellido');
      await tester.enterText(lastnameField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Ingresa el apellido'), findsOneWidget);

      // Test birth date validator
      final birthDateField =
          find.widgetWithText(TextFormField, 'Fecha de Nacimiento');
      await tester.enterText(birthDateField, '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Selecciona la fecha'), findsOneWidget);
    });

    testWidgets('should have correct styling and icons',
        (WidgetTester tester) async {
      // Arrange
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.byIcon(Icons.person_outline), findsNWidgets(2));
      expect(find.byIcon(Icons.calendar_today), findsOneWidget);
      expect(find.byIcon(Icons.date_range), findsOneWidget);
    });

    testWidgets('should have date field as read-only',
        (WidgetTester tester) async {
      // Arrange
      final nameController = TextEditingController();
      final lastnameController = TextEditingController();
      final birthDateController = TextEditingController();

      final widget = PersonalInfoSection(
        nameController: nameController,
        lastnameController: lastnameController,
        birthDateController: birthDateController,
        onSelectDate: () {},
        onValidateForm: () {},
      );

      // Act
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();

      // Assert
      final dateField =
          find.widgetWithText(TextFormField, 'Fecha de Nacimiento');
      final dateFieldWidget = tester.widget<TextFormField>(dateField);
      expect(dateFieldWidget.readOnly, isTrue);
    });
  });
}