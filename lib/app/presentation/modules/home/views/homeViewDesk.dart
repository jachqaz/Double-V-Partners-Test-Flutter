import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:double_v_partners/app/presentation/modules/home/views/widgets/buildUsersList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controller/homeController.dart';

class HomeViewDesk extends StatefulWidget {
  const HomeViewDesk({super.key});

  @override
  State<HomeViewDesk> createState() => _HomeViewDeskState();
}

class _HomeViewDeskState extends State<HomeViewDesk> {
  late HomeController homeController;

  @override
  Widget build(BuildContext context) {
    homeController = context.watch();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        children: [
          // Panel lateral para desktop
          _buildDesktopSidePanel(),
          SizedBox(width: 20),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: BuildUserListWidget(gridCount: 2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopSidePanel() {
    return Container(
      width: 280,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filtros',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[700],
            ),
          ),
          SizedBox(height: 20),
          _buildFilterOption('Todos los usuarios', true),
          _buildFilterOption('Con direcciones', false),
          _buildFilterOption('Sin direcciones', false),
          SizedBox(height: 30),
          Text(
            'Estadísticas',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 10),
          Text('Total: ${homeController.users.length} usuarios'),
          Text('Promedio de direcciones: ${_getAverageAddresses()}'),
        ],
      ),
    );
  }

  Widget _buildFilterOption(String text, bool isSelected) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[700] : Colors.transparent,
              border: Border.all(
                color: isSelected ? Colors.blue[700]! : Colors.grey[400]!,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: isSelected
                ? Icon(Icons.check, size: 14, color: Colors.white)
                : null,
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.blue[700] : Colors.grey[700],
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  double _getAverageAddresses() {
    if (homeController.users.isEmpty) return 0;
    final total =
        homeController.users.fold(0, (sum, user) => sum + user.addressCount);
    return total / homeController.users.length;
  }
}
