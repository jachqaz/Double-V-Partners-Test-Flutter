import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../global/platformUtils.dart';
import '../../cubits.dart';
import '../controller/detailController.dart';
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
    return ChangeNotifierProvider(
      create: (context) => DetailController(
        DetailState(),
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
                onRefresh: context.read<DetailController>().init,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                    height: constraints.maxHeight,
                    child: Stack(
                      children: [
                        if (PlatformUtils.isWeb) DetailViewWeb(),
                        if (PlatformUtils.isMobile) DetailViewMobile(),
                        if (PlatformUtils.isDesktop) DetailViewDesk()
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
