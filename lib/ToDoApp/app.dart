import 'package:first_app/ToDoApp/home.dart';
import 'package:first_app/ToDoApp/widget/setting.dart';
import 'package:first_app/ToDoApp/widget/profile.dart';
import 'package:flutter/material.dart';

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do App',
      //home: HomePage(),
      // ✅ Named routes
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomePage(),
        '/settings': (context) => const SettingsPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'home.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   bool _darkMode = false;

//   void toggleDarkMode(bool value) {
//     setState(() {
//       _darkMode = value;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(
//         brightness: Brightness.light,
//         primarySwatch: Colors.blue,
//       ),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         primarySwatch: Colors.blue,
//       ),
//       themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
//       home: HomePage(
//         darkMode: _darkMode,
//         onDarkModeChanged: toggleDarkMode,
//       ),
//     );
//   }
// }
