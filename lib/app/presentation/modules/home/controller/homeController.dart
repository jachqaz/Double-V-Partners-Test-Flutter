import '../../../../domain/models/address/address.dart';
import '../../../../domain/models/user/user.dart';
import '../../../global/state_notifier.dart';
import '../state/homeState.dart';

class HomeController extends StateNotifier<HomeState> {
  HomeController(
    super.state,
  );

  Future<void> init() async {}
  final List<User> users = [
    User(
      id: '1',
      name: 'Ana',
      lastname: 'García López',
      birthDate: DateTime(1990, 5, 15),
      addresses: [
        Address(
          id: 'addr1',
          country: 'España',
          state: 'Madrid',
          city: 'Madrid',
        ),
        Address(
          id: 'addr2',
          country: 'España',
          state: 'Barcelona',
          city: 'Barcelona',
        ),
        Address(
          id: 'addr3',
          country: 'España',
          state: 'Valencia',
          city: 'Valencia',
        ),
        Address(
          id: 'addr4',
          country: 'España',
          state: 'Andalucía',
          city: 'Sevilla',
        ),
      ],
    ),
  ];
}
