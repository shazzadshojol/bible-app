// import 'package:bible_app/views/screens/home_page.dart';
// import 'package:bible_app/views/screens/project_uplode_screen.dart';
// import 'package:flutter/material.dart';
//
// import 'class_details_screen.dart';
// import 'student_profile.dart';
//
// class BottomNav extends StatefulWidget {
//   const BottomNav({super.key});
//
//   @override
//   State<BottomNav> createState() => _BottomNavState();
// }
//
// class _BottomNavState extends State<BottomNav> {
//   // Fixed syntax
//   int _currentIndex = 0; // Fixed syntax
//
//   // List of screens to be displayed
//   final List<Widget> _screens = [
//     // Fixed syntax
//     const HomePage(),
//     const ClassDetailsScreen(showBackButton: false),
//     const ProjectUploadScreen(showBackButton: false),
//     const StudentProfile(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(index: _currentIndex, children: _screens),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: const Color(0xFF4CAF50),
//         unselectedItemColor: Colors.grey,
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Classes'),
//           // Fixed syntax
//           BottomNavigationBarItem(
//             icon: Icon(Icons.assignment),
//             label: 'Projects',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }
import 'package:bible_app/views/screens/home_page.dart';
import 'package:bible_app/views/screens/project_uplode_screen.dart';
import 'package:flutter/material.dart';

import 'class_details_screen.dart';
import 'student_profile.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState(); // Fixed: Removed * and added _
}

class _BottomNavState extends State<BottomNav> {
  // Fixed: Removed * and added _
  int _currentIndex = 0; // Fixed: Removed * and added _

  // List of screens to be displayed
  final List<Widget> _screens = [
    // Fixed: Removed * and added _
    const HomePage(),
    const ClassDetailsScreen(showBackButton: false),
    const ProjectUploadScreen(showBackButton: false),
    // Fixed: Corrected class name
    const StudentProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex, // Fixed: Removed *
        children: _screens, // Fixed: Removed *
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF4CAF50),
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        // Fixed: Removed *
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Fixed: Removed *
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Classes'),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Projects',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
