import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/modules/detail/views/detailView.dart';
import '../../presentation/modules/home/views/homeView.dart';
import '../../presentation/myApp.dart';
import 'paths.dart';
import 'routes.dart';

mixin RouterMixin on State<MyApp> {
  final _router = GoRouter(
    initialLocation: Paths.detail,
    errorBuilder: (_, state) => HomeView(),
    routes: [
      GoRoute(
        name: Routes.home,
        path: Paths.home,
        builder: (_, __) => HomeView(),
      ),
      GoRoute(
        name: Routes.detail,
        path: Paths.detail,
        builder: (_, state) => DetailView(
          idUser: state.pathParameters['idUser']!,
        ),
      ),
    ],
  );

  GoRouter get router => _router;
}
