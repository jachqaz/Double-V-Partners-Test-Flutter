// lib/app/presentation/modules/home/views/homeViewMobile.dart
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeHeaderWidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/homeController.dart';
import 'widgets/buildUsersList.dart';

class HomeViewMobile extends StatefulWidget {
  const HomeViewMobile({super.key});

  @override
  State<HomeViewMobile> createState() => _HomeViewMobileState();
}

class _HomeViewMobileState extends State<HomeViewMobile> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    context.read<HomeController>().searchUsers(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          HomeHeaderWidget(
            onSearchChanged: _onSearchChanged,
            searchController: _searchController,
          ),
          Expanded(
            child: BuildUserListWidget(gridCount: 1),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}