// import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'application_form.dart';
// import 'assignment_page.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Glassmorphic App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorSchemeSeed: const Color.fromARGB(255, 51, 33, 243),
//         brightness: Brightness.dark,
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _page = 0;

//   // Pages for tabs. NOTE: index 1 is reserved for Assignment push
//   final List<Widget> _pages = const [
//     // 0 - Home (ApplicationForm)
//     ApplicationForm(),
//     // 1 - placeholder; tapping assignment will push a new Route instead of switching
//     Center(child: Text("Assignment (opens new page)", style: TextStyle(fontSize: 18))),
//     // 2 - Profile
//     Center(child: Text("Profile Page", style: TextStyle(fontSize: 20))),
//     // 3 - Settings
//     Center(child: Text("Settings Page", style: TextStyle(fontSize: 20))),
//   ];

//   void _onNavTap(int index) {
//     if (index == 1) {
//       // Open AssignmentPage as a new route (no duplicate navbars)
//       Navigator.of(context).push(
//         MaterialPageRoute(builder: (_) => const AssignmentPage()),
//       );
//       return;
//     }
//     setState(() => _page = index);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_page],
//       bottomNavigationBar: CurvedNavigationBar(
//         index: _page,
//         height: 64,
//         backgroundColor: Colors.transparent,
//         color: const Color.fromARGB(255, 51, 33, 243),
//         buttonBackgroundColor: Colors.cyanAccent,
//         animationDuration: const Duration(milliseconds: 300),
//         items: const [
//           Icon(Icons.home, color: Colors.white, size: 28),
//           Icon(Icons.assignment, color: Colors.white, size: 28),
//           Icon(Icons.person, color: Colors.white, size: 28),
//           Icon(Icons.settings, color: Colors.white, size: 28),
//         ],
//         onTap: _onNavTap,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'application_form.dart';
import 'assignment_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Fancy Form',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ApplicationForm(),  // page 0
    AssignmentPage(),       // page 1
    Center(child: Text("Profile", style: TextStyle(fontSize: 24))), // page 2
    Center(child: Text("Settings", style: TextStyle(fontSize: 24))), // page 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_currentIndex], // ✅ Switch pages here
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        backgroundColor: Colors.black,
        color: Colors.deepPurple.shade400,
        buttonBackgroundColor: Colors.deepPurple,
        animationDuration: const Duration(milliseconds: 400),
        items: const [
          Icon(Icons.assignment, color: Colors.white),
          Icon(Icons.star, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
          Icon(Icons.settings, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index; // ✅ Update index instead of opening new page
          });
        },
      ),
    );
  }
}
