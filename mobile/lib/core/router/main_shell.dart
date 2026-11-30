import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medlink/core/router/app_routes.dart';
import 'package:medlink/shared/widgets/app_bottom_nav_bar.dart';

class MainShell extends StatelessWidget {
  const MainShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onTabTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        onSellTap: () => context.push(AppRoutes.sell),
      ),
    );
  }
}
