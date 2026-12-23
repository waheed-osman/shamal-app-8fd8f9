import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'culture_screen.dart';
import 'health_screen.dart';
import 'islamic_screen.dart';
import 'tools_screen.dart';
import 'settings_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    final List<Widget> screens = const [
      CultureScreen(),
      HealthScreen(),
      IslamicScreen(),
      ToolsScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: provider.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: provider.currentIndex,
        onDestinationSelected: (index) {
          provider.setIndex(index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_rounded),
            label: 'الثقافة',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_rounded),
            label: 'الصحة',
          ),
          NavigationDestination(
            icon: Icon(Icons.mosque_rounded),
            label: 'الإسلاميات',
          ),
          NavigationDestination(
            icon: Icon(Icons.handyman_rounded),
            label: 'الأدوات',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_rounded),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }
}
