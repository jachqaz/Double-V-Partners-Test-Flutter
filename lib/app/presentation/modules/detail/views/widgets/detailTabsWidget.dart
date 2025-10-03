// lib/app/presentation/modules/detail/views/widgets/detail_tabs_widget.dart
import 'package:flutter/material.dart';

class DetailTabsWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabChanged;
  final int addressCount;

  const DetailTabsWidget({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
    required this.addressCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: TabBar(
        indicatorColor: Colors.blue[600],
        labelColor: Colors.blue[600],
        unselectedLabelColor: Colors.grey[600],
        indicatorSize: TabBarIndicatorSize.tab,
        onTap: onTabChanged,
        tabs: [
          Tab(
            icon: const Icon(Icons.person, size: 20),
            text: 'Información',
          ),
          Tab(
            icon: const Icon(Icons.location_on, size: 20),
            text: 'Direcciones ($addressCount)',
          ),
        ],
      ),
    );
  }
}
