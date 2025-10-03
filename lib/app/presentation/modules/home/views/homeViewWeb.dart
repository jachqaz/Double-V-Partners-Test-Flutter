// lib/app/presentation/modules/home/views/homeViewWeb.dart
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/homeHeaderWidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/homeController.dart';
import 'widgets/buildUsersList.dart';

class HomeViewWeb extends StatefulWidget {
  const HomeViewWeb({super.key});

  @override
  State<HomeViewWeb> createState() => _HomeViewWebState();
}

class _HomeViewWebState extends State<HomeViewWeb> {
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
      padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 20),
      child: Column(
        children: [
          HomeHeaderWidget(
            onSearchChanged: _onSearchChanged,
            searchController: _searchController,
          ),
          const SizedBox(height: 20),
          // Filtros para web (en línea horizontal)
          _buildWebFilters(),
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
              child: BuildUserListWidget(gridCount: 3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWebFilters() {
    // Definir filtros con tipos explícitos
    final filters = <Map<String, dynamic>>[
      {'value': 'all', 'label': 'Todos', 'icon': Icons.people},
      {
        'value': 'with_addresses',
        'label': 'Con Direcciones',
        'icon': Icons.location_on
      },
      {
        'value': 'without_addresses',
        'label': 'Sin Direcciones',
        'icon': Icons.location_off
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: filters.map((filter) {
          final isSelected = _selectedFilter == filter['value'];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilterChip(
              selected: isSelected,
              onSelected: (selected) =>
                  _onFilterChanged(filter['value'] as String),
              label: Text(filter['label'] as String),
              // Cast explícito a String
              avatar: Icon(filter['icon'] as IconData, size: 16),
              // Cast explícito a IconData
              selectedColor: Colors.blue[100],
              checkmarkColor: Colors.blue[600],
              labelStyle: TextStyle(
                color: isSelected ? Colors.blue[800] : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}