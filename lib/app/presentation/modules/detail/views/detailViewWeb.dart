import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/UserProfileCardWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/user/user.dart';
import '../controller/detailController.dart';

class DetailViewWeb extends StatefulWidget {
  const DetailViewWeb({super.key});

  @override
  State<DetailViewWeb> createState() => _DetailViewWebState();
}

class _DetailViewWebState extends State<DetailViewWeb> {
  late DetailController detailController;

  @override
  Widget build(BuildContext context) {
    detailController = context.watch<DetailController>();
    final user = detailController.user;

    if (user == null) return Center(child: CircularProgressIndicator());

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 120, vertical: 20),
      child: Column(
        children: [
          _buildWebHeader(user),
          SizedBox(height: 20),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: UserProfileCardWidget(user: user)),
                SizedBox(width: 20),
                Expanded(
                  flex: 2,
                  child: AddressListCard(
                    user: user,
                    onAddAddress: () {},
                    onEditAddress: (_) {},
                    onDeleteAddress: (_) {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWebHeader(User user) {
    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
          onPressed: () => Navigator.of(context).pop(),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Text(
            'Detalles del Usuario',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
        ),
        DetailActionButtons(
          onEditUser: () {},
          onContactUser: () {},
          onDeleteUser: () {},
        ),
      ],
    );
  }
}
