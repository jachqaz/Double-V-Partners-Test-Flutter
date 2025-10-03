// lib/app/presentation/modules/home/views/widgets/home_header_widget.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../global/platformUtils.dart';
import '../../controller/homeController.dart';

class HomeHeaderWidget extends StatelessWidget {
  final VoidCallback onSearchChanged;
  final TextEditingController searchController;

  const HomeHeaderWidget({
    super.key,
    required this.onSearchChanged,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    final stats = context.read<HomeController>().getStats();

    if (PlatformUtils.isWeb) {
      return _buildWebHeader(stats);
    } else if (PlatformUtils.isDesktop) {
      return _buildDesktopHeader(stats);
    } else {
      return _buildMobileHeader();
    }
  }

  Widget _buildWebHeader(Map<String, dynamic> stats) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Gestión de Usuarios',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
            ),
            _buildSearchField(),
            const SizedBox(width: 16),
            _buildStatsBadge(stats),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDesktopHeader(Map<String, dynamic> stats) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Usuarios Registrados',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
          _buildSearchField(),
          const SizedBox(width: 16),
          _buildStatsBadge(stats),
        ],
      ),
    );
  }

  Widget _buildMobileHeader() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          _buildSearchField(),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      width: PlatformUtils.isWeb ? 300 : double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: searchController,
        onChanged: (value) => onSearchChanged(),
        decoration: InputDecoration(
          hintText: 'Buscar por nombre...',
          prefixIcon: Icon(Icons.search, color: Colors.blue[600]),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildStatsBadge(Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.people, size: 16, color: Colors.blue[600]),
          const SizedBox(width: 8),
          Text(
            '${stats['totalUsers']} usuarios',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.blue[700],
            ),
          ),
        ],
      ),
    );
  }
}
