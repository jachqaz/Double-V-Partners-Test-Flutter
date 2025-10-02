import 'package:double_v_partners/app/presentation/modules/detail/views/widgets/UserProfileCardWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/user/user.dart';
import '../controller/detailController.dart';

class DetailViewMobile extends StatefulWidget {
  const DetailViewMobile({super.key});

  @override
  State<DetailViewMobile> createState() => _DetailViewMobileState();
}

class _DetailViewMobileState extends State<DetailViewMobile> {
  late DetailController detailController;

  @override
  Widget build(BuildContext context) {
    detailController = context.watch<DetailController>();
    final user = detailController.user;

    if (user == null) return Center(child: CircularProgressIndicator());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue[600]!, Colors.blue[800]!],
                    ),
                  ),
                  child: Center(
                      child:
                          UserProfileCardWidget(user: user, isCompact: true)),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverAppBarDelegate(
                TabBar(
                  labelColor: Colors.blue[700],
                  unselectedLabelColor: Colors.grey[600],
                  indicatorColor: Colors.blue[700],
                  tabs: [
                    Tab(text: 'Información'),
                    Tab(text: 'Direcciones (${user.addressCount})'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _buildUserInfoTab(user),
              _buildAddressesTab(user),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.blue[600],
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildUserInfoTab(User user) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        UserProfileCardWidget(user: user),
        SizedBox(height: 16),
        DetailActionButtons(
          onEditUser: () {},
          onContactUser: () {},
          onDeleteUser: () {},
          isCompact: true,
        ),
      ],
    );
  }

  Widget _buildAddressesTab(User user) {
    return AddressListCard(
      user: user,
      onAddAddress: () {},
      onEditAddress: (_) {},
      onDeleteAddress: (_) {},
      showAddButton: false,
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverAppBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}
