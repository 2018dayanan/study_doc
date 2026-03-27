import 'package:dot_navigation_bar/dot_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../category/presentation/screens/category_screen.dart';
import '../../../favorites/presentation/screens/favorites_screen.dart';
import '../../../search/presentation/screens/search_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import 'home_screen.dart';

class MainBottomNavigation extends StatefulWidget {
  const MainBottomNavigation({super.key});

  @override
  State<MainBottomNavigation> createState() => _MainBottomNavigationState();
}

class _MainBottomNavigationState extends State<MainBottomNavigation> {
  int _selectedIndex = 0;
  bool _isLoggedIn = true; // For now default to true since we called login
  final Set<int> _loginRequiredTabs = {2, 3, 4}; // favorites, chat, profile

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Assuming 'status' is the key for login status in the user's logic
    setState(() {
      _isLoggedIn = prefs.getBool('status') ?? true;
    });
  }

  Widget _getScreen(int index) {
    if (_loginRequiredTabs.contains(index) && !_isLoggedIn) {
      return const Center(child: Text('Please login to access this feature.'));
    }

    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const CategoryScreen();
      case 2:
        return const SearchScreen();
      case 3:
        return const FavoritesScreen();
      case 4:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  void _onItemTapped(int index) async {
    if (_loginRequiredTabs.contains(index)) {
      await _checkLoginStatus();
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _getScreen(_selectedIndex),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: DotNavigationBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              backgroundColor: AppColors.primary,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white.withOpacity(0.6),
              dotIndicatorColor: Colors.white,
              paddingR: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              marginR: const EdgeInsets.all(0),
              items: [
                DotNavigationBarItem(icon: const Icon(Icons.home_rounded)),
                DotNavigationBarItem(icon: const Icon(Icons.category_rounded)),
                DotNavigationBarItem(icon: const Icon(Icons.search)),
                DotNavigationBarItem(icon: const Icon(Icons.favorite_rounded)),
                DotNavigationBarItem(icon: const Icon(Icons.person_rounded)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
