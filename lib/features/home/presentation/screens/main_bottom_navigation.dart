import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../category/presentation/screens/category_screen.dart';
import '../../../favorites/presentation/screens/favorites_screen.dart';
import '../../../search/presentation/screens/search_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../nearby_books/presentation/screens/nearby_books_screen.dart';
import 'home_screen.dart';

class MainTopNavigation extends StatefulWidget {
  const MainTopNavigation({super.key});

  @override
  State<MainTopNavigation> createState() => _MainTopNavigationState();
}

class _MainTopNavigationState extends State<MainTopNavigation>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoggedIn = true;
  final Set<int> _loginRequiredTabs = {3, 4, 5};

  final List<_TabItem> _tabs = [
    _TabItem(icon: Icons.home_rounded, label: 'Home'),
    _TabItem(icon: Icons.category_rounded, label: 'Category'),
    _TabItem(icon: Icons.map_rounded, label: 'Nearby'),
    _TabItem(icon: Icons.search, label: 'Search'),
    _TabItem(icon: Icons.favorite_rounded, label: 'Favorites'),
    _TabItem(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);
    _checkLoginStatus();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isLoggedIn = prefs.getBool('status') ?? true;
    });
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return;
    final index = _tabController.index;
    if (_loginRequiredTabs.contains(index) && !_isLoggedIn) {
      // Optionally show a snackbar or redirect to login
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to access this feature.')),
      );
      // Revert to previous tab
      _tabController.index = _tabController.previousIndex;
    }
  }

  Widget _buildScreen(int index) {
    if (_loginRequiredTabs.contains(index) && !_isLoggedIn) {
      return const Center(child: Text('Please login to access this feature.'));
    }
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const CategoryScreen();
      case 2:
        return const NearbyBooksScreen();
      case 3:
        return const SearchScreen();
      case 4:
        return const FavoritesScreen();
      case 5:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        // Left: App logo / name
        title: Text(
          'Study Doc', 
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        // Right: Action icons (like FB's messenger, notifications, search)
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              // Quick search action
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_rounded, color: Colors.white),
            onPressed: () {
              // Notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.message_rounded, color: Colors.white),
            onPressed: () {
              // Messages / Chat
            },
          ),
        ],
        // Facebook-style tab bar sits at the bottom of the AppBar
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false, // Set true if you add more tabs
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.55),
          tabs: _tabs
              .map(
                (tab) => Tab(
                  icon: Icon(tab.icon, size: 24),
                  // Uncomment below to show labels like FB desktop
                  // text: tab.label,
                ),
              )
              .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics:
            const NeverScrollableScrollPhysics(), // Disable swipe if desired
        children: List.generate(_tabs.length, (index) => _buildScreen(index)),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final String label;
  const _TabItem({required this.icon, required this.label});
}
