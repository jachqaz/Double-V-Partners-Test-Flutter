// lib/app/presentation/modules/home/views/homeView.dart
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeFloatingActionButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../global/platformUtils.dart';
import '../../cubits.dart';
import '../controller/homeController.dart';
import '../state/homeState.dart';
import 'homeViewDesk.dart';
import 'homeViewMobile.dart';
import 'homeViewWeb.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeController(
        HomeState(),
      )..init(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: Text(
            'Gestión de Usuarios',
            style: TextStyle(
              color: Colors.blue[800],
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            // Botón de refresh
            IconButton(
              icon: Icon(Icons.refresh, color: Colors.blue[600]),
              onPressed: () => context.read<HomeController>().refreshUsers(),
            ),
          ],
        ),
        body: BlocBuilder<HomeCubit, Object>(
          builder: (context, state) => SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => RefreshIndicator(
                onRefresh: context.read<HomeController>().refreshUsers,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                    height: constraints.maxHeight,
                    child: Stack(
                      children: [
                        if (PlatformUtils.isWeb) HomeViewWeb(),
                        if (PlatformUtils.isMobile) HomeViewMobile(),
                        if (PlatformUtils.isDesktop) HomeViewDesk()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        // ✅ BOTÓN FLOTANTE PARA CREAR USUARIO
        floatingActionButton: const HomeFloatingActionButton(),
      ),
    );
  }
}