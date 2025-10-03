// lib/app/config/providers/blocsProviders.dart
import 'package:double_v_partners/app/presentation/modules/create/controller/createController.dart';
import 'package:double_v_partners/app/presentation/modules/create/cubit/createCubit.dart';
import 'package:double_v_partners/app/presentation/modules/create/state/createState.dart';
import 'package:double_v_partners/app/presentation/modules/detail/controller/detailController.dart';
import 'package:double_v_partners/app/presentation/modules/home/controller/homeController.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../domain/useCase/notificationService.dart';
import '../../presentation/modules/detail/cubit/detailCubit.dart';
import '../../presentation/modules/detail/state/detailState.dart';
import '../../presentation/modules/home/cubit/homeCubit.dart';
import '../../presentation/modules/home/state/homeState.dart';
import '../../presentation/myApp.dart';
import '../router/routerSimpleCubit.dart';

class BlocsProviders extends StatelessWidget {
  const BlocsProviders({super.key});

  @override
  Widget build(BuildContext context) {
    List<SingleChildWidget> providers = [];
    providers.addAll(buildBlocProvider);
    providers.addAll(buildChangeNotifierProvider);
    return MultiBlocProvider(providers: providers, child: const MyApp());
  }

  List<SingleChildWidget> get buildBlocProvider {
    return [
      BlocProvider(
        create: (context) =>
            RouterSimpleCubit(context.watch<RouterSimpleCubit>().state),
      ),
      BlocProvider(
        create: (context) => HomeCubit(HomeState()),
      ),
      BlocProvider(
        create: (context) => DetailCubit(DetailState()),
      ),
      BlocProvider(
        create: (context) => CreateCubit(CreateState()),
      ),
    ];
  }

  List<SingleChildWidget> get buildChangeNotifierProvider {
    return [
      // ✅ SERVICIO DE NOTIFICACIONES (Singleton)
      ChangeNotifierProvider<NotificationService>(
        create: (context) => NotificationService(),
        lazy: false,
      ),

      // ✅ HOME CONTROLLER
      ChangeNotifierProvider<HomeController>(
        create: (context) => HomeController(HomeState()),
      ),

      // ✅ CREATE CONTROLLER
      ChangeNotifierProvider<CreateController>(
        create: (context) => CreateController(CreateState()),
      ),

      // ✅ DETAIL CONTROLLER - Ahora puede crearse aquí porque el constructor es simple
      ChangeNotifierProvider<DetailController>(
        create: (context) => DetailController(DetailState()),
      ),
    ];
  }
}