import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'games_screen.dart';
import 'health_screen.dart';
import 'tools_screen.dart';
import 'entertainment_screen.dart';
import 'islamic_screen.dart';
import 'calendar_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Widget> _screens = const [
    GamesScreen(),
    HealthScreen(),
    ToolsScreen(),
    EntertainmentScreen(),
    IslamicScreen(),
    CalendarScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(
          index: provider.currentNavIndex,
          children: _screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: provider.currentNavIndex,
          onDestinationSelected: (index) => provider.setNavIndex(index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.sports_esports_outlined),
              selectedIcon: Icon(Icons.sports_esports_rounded),
              label: 'الألعاب',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_outline_rounded),
              selectedIcon: Icon(Icons.favorite_rounded),
              label: 'الصحة',
            ),
            NavigationDestination(
              icon: Icon(Icons.handyman_outlined),
              selectedIcon: Icon(Icons.handyman_rounded),
              label: 'الأدوات',
            ),
            NavigationDestination(
              icon: Icon(Icons.celebration_outlined),
              selectedIcon: Icon(Icons.celebration_rounded),
              label: 'الترفيه',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'الإسلاميات',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month_rounded),
              label: 'الروزنامة',
            ),
          ],
        ),
      ),
    );
  }
}
