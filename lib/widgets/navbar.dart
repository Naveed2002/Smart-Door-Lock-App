import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/visitors_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile_screen.dart';

class BottomNavBar extends StatefulWidget {
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;
  Map<String, dynamic>? _selectedLock;
  List<Map<String, dynamic>> _allLocks = [];

  void _onLockSelected(Map<String, dynamic> lock) {
    // Use addPostFrameCallback to avoid calling setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _selectedLock = lock;
        });
      }
    });
  }

  void _onLocksUpdated(List<Map<String, dynamic>> locks) {
    // Use addPostFrameCallback to avoid calling setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _allLocks = locks;
          // If the previously selected lock is no longer available, clear selection
          if (_selectedLock != null &&
              !locks.any((lock) => lock['id'] == _selectedLock!['id'])) {
            _selectedLock = null;
          }
        });
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            selectedLock: _selectedLock,
            allLocks: _allLocks,
            onLockSelected: _onLockSelected,
          ),
          VisitorsScreen(),
          NotificationsScreen(),
          ProfileScreen(
            onLockSelected: _onLockSelected,
            onLocksUpdated: _onLocksUpdated,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Visitors'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
