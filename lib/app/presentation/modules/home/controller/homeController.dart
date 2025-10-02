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
      lastname: 'García',
      birthDate: DateTime(1990, 5, 15),
      addresses: [],
    ),
  ];
}
