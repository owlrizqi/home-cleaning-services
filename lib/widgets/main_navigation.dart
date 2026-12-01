import 'package:flutter/material.dart';
import 'package:flutter_sep/screens/dashboard.dart';
import 'package:flutter_sep/screens/profile.dart';
import 'package:flutter_sep/screens/report.dart';
import 'package:flutter_sep/screens/schedule.dart';
import 'package:flutter_sep/screens/setting.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use IndexedStack to manage the screens efficiently
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          Profile(), // Profile Screen
          Schedule(), // Schedule Screen
          Dashboard(),     // Home Screen
          Report(),   // Report Screen
          Setting(), // Settings Screen
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.verified_user), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Schedule'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: 'Report'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,      // Change the unselected icon color
        onTap: _onItemTapped,
      ),
    );
  }
}
