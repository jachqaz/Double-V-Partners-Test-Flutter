import 'package:double_v_partners/app/data/localStorageService.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('LocalStorageService', () {
    late LocalStorageService storageService;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      storageService = await LocalStorageService.getInstance();
    });

    test('should store and retrieve string', () async {
      await storageService.setString('test_key', 'test_value');
      expect(storageService.getString('test_key'), 'test_value');
    });

    test('should store and retrieve complex objects', () async {
      final testObject = {'name': 'Test', 'value': 123};
      await storageService.setObject('test_object', testObject);
      expect(storageService.getObject('test_object'), testObject);
    });

    test('should handle JSON decoding errors gracefully', () {
      // Test para manejo de errores en JSON
    });
  });
}
