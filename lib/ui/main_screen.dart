import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'favorite_page.dart';
import 'home_page.dart';
import 'settings_page.dart';

class BottomNavProvider extends ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final List<Widget> _bottomNavPages = [
    HomePage(),
    const FavoritePage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BottomNavProvider(),
      child: Consumer<BottomNavProvider>(
        builder: (context, navProvider, _) {
          return Scaffold(
            body: _bottomNavPages[navProvider.currentIndex],
            bottomNavigationBar: NavigationBar(
              selectedIndex: navProvider.currentIndex,
              onDestinationSelected: (index) {
                navProvider.setIndex(index);
              },
              indicatorColor: Colors.red.withValues(alpha: 0.2),
              destinations: const [
                NavigationDestination(
                  selectedIcon: Icon(Icons.home, color: Colors.red),
                  icon: Icon(Icons.home_outlined),
                  label: 'Beranda',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.favorite, color: Colors.red),
                  icon: Icon(Icons.favorite_border),
                  label: 'Favorit',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.settings, color: Colors.red),
                  icon: Icon(Icons.settings_outlined),
                  label: 'Pengaturan',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
