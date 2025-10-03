// lib/app/presentation/modules/detail/views/detailView.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../global/platformUtils.dart';
import '../controller/detailController.dart';
import '../cubit/detailCubit.dart';
import '../state/detailState.dart';
import 'detailViewDesk.dart';
import 'detailViewMobile.dart';
import 'detailViewWeb.dart';

class DetailView extends StatefulWidget {
  final String idUser;

  const DetailView({super.key, required this.idUser});

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  @override
  Widget build(BuildContext context) {
    // ✅ CORREGIDO: Crear el estado con el userId y pasarlo al controller
    return ChangeNotifierProvider(
      create: (context) => DetailController(
        DetailState(userId: widget.idUser), // ✅ userId en el estado
      )..init(),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: BlocBuilder<DetailCubit, Object>(
          builder: (context, state) => SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => RefreshIndicator(
                onRefresh: () => context.read<DetailController>().refreshUser(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                    height: constraints.maxHeight,
                    child: Stack(
                      children: [
                        if (PlatformUtils.isWeb)
                          DetailViewWeb(userId: widget.idUser),
                        if (PlatformUtils.isMobile)
                          DetailViewMobile(userId: widget.idUser),
                        if (PlatformUtils.isDesktop)
                          DetailViewDesk(userId: widget.idUser),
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