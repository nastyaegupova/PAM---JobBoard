import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/applications_model.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,

      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.work),
            label: 'Jobs',
          ),
          NavigationDestination(
            // Consumer: перерисовывается только иконка с цифрой
            icon: Consumer<ApplicationsModel>(
              builder: (context, apps, child) => Badge(
                isLabelVisible: apps.count > 0,
                label: Text('${apps.count}'),
                child: child!,
              ),
              child: const Icon(Icons.description),
            ),
            label: 'Applications',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}