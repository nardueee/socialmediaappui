import 'package:flutter/material.dart';
import 'package:midterm_act/screens/home_screen.dart'; // Make sure this path is correct

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;

  // List of the screens. HomeScreen is the first one!
  static final List<Widget> _widgetOptions = <Widget>[
    HomeScreen(), // Your existing home screen from home_screen.dart
    const Center(child: Text('Reels Screen Content')),    // Placeholder for Reels
    const Center(child: Text('Message Screen Content')),     // Placeholder for Message
    const Center(child: Text('Search Screen Content')),   // Placeholder for Search
    const Center(child: Text('Profile Screen Content')),  // Placeholder for Profile
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body changes based on which tab is selected.
      // The AppBar is now handled by each individual screen (like HomeScreen).
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        // Styling for the Instagram look
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        iconSize: 30,
        elevation: 5, // Adds a subtle shadow above the nav bar
      ),
    );
  }
}