import 'package:flutter/material.dart';
import 'package:inspo/data/device_store.dart';
import 'package:inspo/pages/dashboard_page.dart';
import 'package:inspo/pages/routines_page.dart';
import 'package:inspo/theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DeviceStore _store = DeviceStore();
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(store: _store),
      RoutinesPage(store: _store),
    ];

    return Scaffold(
      backgroundColor: kBackdrop,
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Theme.of(context).cardColor,
        indicatorColor: kInk.withValues(alpha: 0.08),
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule_outlined),
            selectedIcon: Icon(Icons.schedule),
            label: 'Routines',
          ),
        ],
      ),
    );
  }
}
