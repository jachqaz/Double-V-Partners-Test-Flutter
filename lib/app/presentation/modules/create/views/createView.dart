// lib/app/presentation/modules/create/views/createView.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../global/platformUtils.dart';
import '../controller/createController.dart';
import '../cubit/createCubit.dart';
import '../state/createState.dart';
import 'createViewDesk.dart';
import 'createViewMobile.dart';
import 'createViewWeb.dart';

class CreateView extends StatefulWidget {
  const CreateView({super.key});

  @override
  State<CreateView> createState() => _CreateViewState();
}

class _CreateViewState extends State<CreateView> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CreateController(
        CreateState(),
      )..init(),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: BlocBuilder<CreateCubit, Object>(
          builder: (context, state) => SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: Stack(
                    children: [
                      if (PlatformUtils.isWeb) const CreateViewWeb(),
                      if (PlatformUtils.isMobile) const CreateViewMobile(),
                      if (PlatformUtils.isDesktop) const CreateViewDesk(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}