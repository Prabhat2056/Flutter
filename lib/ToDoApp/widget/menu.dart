import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          UserAccountsDrawerHeader(
            accountName: Text("Agrim Dahal"),
            accountEmail: Text("agrim123@email.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('image/asd.jpg'), // replace with your image
            ),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
            ),
          ),

          // Home
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),

          // Profile
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profile'),
            onTap: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),

          // Settings
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
               Navigator.pushNamed(context, '/settings');
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => SettingsPage(
              //       darkMode: widget.darkMode,
              //       onDarkModeChanged: widget.onDarkModeChanged,
              //     ),
              //   ),
              // );
              
            },
          ),

          
          ListTile(
            leading: Icon(Icons.check_circle_outline),
            title: Text('My Tasks'),
            onTap: () {
              Navigator.pushNamed(context, '/tasks');
            },
          ),

          Divider(),

          // Logout
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              // Handle logout logic here
              Navigator.popUntil(context, ModalRoute.withName('/login'));
            },
          ),
        ],
      ),
    );
  }
}
