import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../global/platformUtils.dart';
import '../../cubits.dart';
import '../controller/createController.dart';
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
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          actions: [],
        ),
        body: BlocBuilder<HomeCubit, Object>(
          builder: (context, state) => SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => RefreshIndicator(
                onRefresh: context.read<CreateController>().init,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                    height: constraints.maxHeight,
                    child: Stack(
                      children: [
                        if (PlatformUtils.isWeb) CreateViewWeb(),
                        if (PlatformUtils.isMobile) CreateViewMobile(),
                        if (PlatformUtils.isDesktop) CreateViewDesk()
                      ],
                    ),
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
