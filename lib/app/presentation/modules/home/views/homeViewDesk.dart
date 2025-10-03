// lib/app/presentation/modules/home/views/homeViewDesk.dart
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeFiltersWidget.dart';
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeHeaderWidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/homeController.dart';
import 'widgets/buildUsersList.dart';

class HomeViewDesk extends StatefulWidget {
  const HomeViewDesk({super.key});

  @override
  State<HomeViewDesk> createState() => _HomeViewDeskState();
}

class _HomeViewDeskState extends State<HomeViewDesk> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _applyFilters();
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    _applyFilters();
  }

  void _applyFilters() {
    final controller = context.read<HomeController>();
    controller.applyFilters(
      searchQuery: _searchController.text,
      addressFilter: _selectedFilter,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Panel lateral de filtros
          SizedBox(
            width: 300,
            child: HomeFiltersWidget(
              selectedFilter: _selectedFilter,
              onFilterChanged: _onFilterChanged,
            ),
          ),
          const SizedBox(width: 20),
          // Contenido principal
          Expanded(
            child: Column(
              children: [
                HomeHeaderWidget(
                  onSearchChanged: _onSearchChanged,
                  searchController: _searchController,
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: BuildUserListWidget(gridCount: 2),
                  ),
                ),
              ],
            ),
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