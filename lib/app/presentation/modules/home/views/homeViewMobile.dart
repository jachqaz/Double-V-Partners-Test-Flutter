import 'package:double_v_partners/app/presentation/modules/home/views/widgets/buildUsersList.dart';
import 'package:flutter/material.dart';

class HomeViewMobile extends StatefulWidget {
  const HomeViewMobile({super.key});

  @override
  State<HomeViewMobile> createState() => _HomeViewMobileState();
}

class _HomeViewMobileState extends State<HomeViewMobile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: BuildUserListWidget(gridCount: 1),
    );
  }
}
