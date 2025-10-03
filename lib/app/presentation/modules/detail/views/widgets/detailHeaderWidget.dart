// lib/app/presentation/modules/detail/views/widgets/detail_header_widget.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../config/router/routes.dart';
import '../../../../global/platformUtils.dart';

class DetailHeaderWidget extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;

  const DetailHeaderWidget({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isWeb) {
      return _buildWebHeader(context);
    } else if (PlatformUtils.isDesktop) {
      return _buildDesktopHeader(context);
    } else {
      return _buildMobileHeader(context);
    }
  }

  Widget _buildWebHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          if (showBackButton) ...[
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
              onPressed: () => GoRouter.of(context).goNamed(Routes.home),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
          if (actions != null) ...actions!,
        ],
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          if (showBackButton) ...[
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
              onPressed: () => GoRouter.of(context).goNamed(Routes.home),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
          if (actions != null) ...actions!,
        ],
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context) {
    return AppBar(
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => GoRouter.of(context).goNamed(Routes.home),
            )
          : null,
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.blue[700],
      elevation: 0,
      actions: actions,
    );
  }
}
