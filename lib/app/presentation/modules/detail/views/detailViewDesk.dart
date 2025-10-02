import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/UserProfileCardWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controller/detailController.dart';

class DetailViewDesk extends StatefulWidget {
  const DetailViewDesk({super.key});

  @override
  State<DetailViewDesk> createState() => _DetailViewDeskState();
}

class _DetailViewDeskState extends State<DetailViewDesk> {
  late DetailController detailController;

  @override
  Widget build(BuildContext context) {
    detailController = context.watch<DetailController>();
    final user = detailController.user;

    if (user == null) return Center(child: CircularProgressIndicator());

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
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
    );
  }
}
