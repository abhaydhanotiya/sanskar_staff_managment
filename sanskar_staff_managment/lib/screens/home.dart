import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Widget> _pages = [
    const Center(child: Text('Home Page')),
    const Center(child: Text('Search Page')),
    const Center(child: Text('Profile Page')),
    const Center(child: Text('Settings Page')),
  ];
  int _selectedIndex = 0;

  void _onTabChange(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: GNav(
        activeColor: theme.colorScheme.primary,
        hoverColor: theme.colorScheme.primary.withOpacity(0.1),
        gap: 12,
        haptic: true,
        iconSize: 24,
        rippleColor: theme.colorScheme.primary.withOpacity(0.1),
        tabActiveBorder: Border.all(color: theme.colorScheme.primary, width: 1),
        tabBackgroundColor: theme.colorScheme.primary.withOpacity(0.2),
        tabMargin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        textSize: 16,
        tabs: [
          GButton(
            icon: Icons.home,
            text: 'Home',
            padding: const EdgeInsets.all(12),
            iconColor: theme.colorScheme.onSurface,
            onPressed: () => _onTabChange(0),
          ),
          GButton(
            icon: Icons.search,
            text: 'Search',
            padding: const EdgeInsets.all(12),
            iconColor: theme.colorScheme.onSurface,
            onPressed: () => _onTabChange(1),
          ),
          GButton(
            icon: Icons.person,
            text: 'Profile',
            padding: const EdgeInsets.all(12),
            iconColor: theme.colorScheme.onSurface,
            onPressed: () => _onTabChange(2),
          ),
          GButton(
            icon: Icons.settings,
            text: 'Settings',
            padding: const EdgeInsets.all(12),
            iconColor: theme.colorScheme.onSurface,
            onPressed: () => _onTabChange(3),
          ),
        ],
      ),
    );
  }
}
