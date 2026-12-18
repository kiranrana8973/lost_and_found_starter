import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lost_and_found_starter/app/di/service_locator.dart';
import 'package:lost_and_found_starter/features/auth/presentation/pages/login_page.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_viewmodel.dart';
import 'package:lost_and_found_starter/features/profile/presentation/pages/profile_page.dart';
import 'package:lost_and_found_starter/features/report/presentation/pages/report_page.dart';
import 'package:material_ui/material_ui.dart';

import 'home_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  static const _pages = [HomePage(), ReportPage(), ProfilePage()];
  static const _titles = ['Home', 'Report', 'Profile'];

  void _toggleTheme() {
    // Theme switching goes here.
  }

  void _logout() {
    // Clear the session here once the auth data layer exists.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<AuthViewModel>(),
          child: const LoginPage(),
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        actions: [
          if (_currentIndex == 0) ...[
            IconButton(
              tooltip: 'Change theme',
              icon: const Icon(Icons.dark_mode_outlined),
              onPressed: _toggleTheme,
            ),
            IconButton(
              tooltip: 'Logout',
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            ),
          ],
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Report',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
