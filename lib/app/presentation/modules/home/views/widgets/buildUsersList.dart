import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../domain/models/user/user.dart';
import '../../../../global/platformUtils.dart';
import '../../controller/homeController.dart';

class BuildUserList extends StatefulWidget {
  final int gridCount;

  const BuildUserList({super.key, required this.gridCount});

  @override
  State<BuildUserList> createState() => _BuildUserListState();
}

class _BuildUserListState extends State<BuildUserList> {
  @override
  Widget build(BuildContext context) {
    final HomeController homeController = context.watch();
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.gridCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: PlatformUtils.isMobile ? 1.2 : 1.4,
      ),
      itemCount: homeController.users.length,
      itemBuilder: (context, index) {
        return _buildUserCard(homeController.users[index]);
      },
    );
  }

  Widget _buildUserCard(User user) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => (),
            child: Padding(
              padding: EdgeInsets.all(PlatformUtils.isMobile ? 12 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header con avatar e información básica
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name ?? '',
                              style: TextStyle(
                                fontSize: PlatformUtils.isMobile ? 16 : 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[800],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),

                  // Información de direcciones
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue[100]!.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.blue[600],
                        ),
                        SizedBox(width: 6),
                        Text(
                          '${user.addressCount} dirección(es)',
                          style: TextStyle(
                            fontSize: PlatformUtils.isMobile ? 12 : 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),

                  // Fecha de nacimiento
                  Text(
                    'Nacimiento:',
                    style: TextStyle(
                      fontSize: PlatformUtils.isMobile ? 11 : 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    _formatDate(user.birthDate ?? DateTime(1990, 5, 15)),
                    style: TextStyle(
                      fontSize: PlatformUtils.isMobile ? 12 : 14,
                      color: Colors.grey[800],
                    ),
                  ),

                  Spacer(),

                  // Botón de acción
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => (),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[600],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                      ),
                      child: Text(
                        'Ver Detalles',
                        style: TextStyle(
                          fontSize: PlatformUtils.isMobile ? 12 : 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
