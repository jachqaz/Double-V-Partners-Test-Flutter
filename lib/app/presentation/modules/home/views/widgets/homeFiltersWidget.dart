// lib/app/presentation/modules/home/views/widgets/home_filters_widget.dart
import 'package:flutter/material.dart';

class HomeFiltersWidget extends StatelessWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const HomeFiltersWidget({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    const filters = [
      _FilterOption(
          value: 'all', label: 'Todos los usuarios', icon: Icons.people),
      _FilterOption(
          value: 'with_addresses',
          label: 'Con direcciones',
          icon: Icons.location_on),
      _FilterOption(
          value: 'without_addresses',
          label: 'Sin direcciones',
          icon: Icons.location_off),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header del panel de filtros
          Row(
            children: [
              Icon(Icons.filter_list, color: Colors.blue[700], size: 20),
              const SizedBox(width: 8),
              Text(
                'Filtrar Usuarios',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 16),

          // Opciones de filtro
          ...filters.map((filter) {
            return _buildFilterItem(
              filter: filter,
              isSelected: selectedFilter == filter.value,
            );
          }).toList(),

          const SizedBox(height: 20),

          // Estadísticas rápidas
          _buildQuickStats(context),
        ],
      ),
    );
  }

  Widget _buildFilterItem({
    required _FilterOption filter,
    required bool isSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => onFilterChanged(filter.value),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[50] : Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.blue[200]! : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                // Icono
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue[600] : Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    filter.icon,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),

                // Texto
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        filter.label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color:
                              isSelected ? Colors.blue[800] : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),

                // Indicador de selección
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: Colors.blue[600],
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resumen',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.blue[700],
            ),
          ),
          const SizedBox(height: 8),
          FutureBuilder<int>(
            future: _getUserCountByFilter(selectedFilter),
            builder: (context, snapshot) {
              final count = snapshot.data ?? 0;
              return Text(
                '$count usuario${count != 1 ? 's' : ''}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue[800],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<int> _getUserCountByFilter(String filter) async {
    // En una implementación real, esto vendría del controller
    await Future.delayed(const Duration(milliseconds: 100)); // Simular async
    return 8; // Valor temporal
  }
}

class _FilterOption {
  final String value;
  final String label;
  final IconData icon;

  const _FilterOption({
    required this.value,
    required this.label,
    required this.icon,
  });
}
