 import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Enable Notifications'),
            value: _notificationsEnabled,
            onChanged: (val) {
              setState(() => _notificationsEnabled = val);
            },
          ),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: _darkMode,
            onChanged: (val) {
              setState(() => _darkMode = val);
              // Here you would also trigger theme change in your app
            },
          ),
          ListTile(
            title: const Text('Clear All Tasks'),
            leading: const Icon(Icons.delete_forever),
            onTap: () {
              // Show confirmation dialog before clearing tasks
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Confirm Clear'),
                  content: const Text('Are you sure you want to delete all tasks?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                    TextButton(
                      onPressed: () {
                        // Clear tasks logic here
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('All tasks cleared')));
                      },
                      child: const Text('Yes'),
                    ),
                  ],
                ),
              );
            },
          ),
          ListTile(
            title: const Text('About'),
            leading: const Icon(Icons.info_outline),
            onTap: () {
              // Show about dialog or page
              showAboutDialog(
                context: context,
                applicationName: 'My ToDo App',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2025 Your Name',
              );
            },
          ),
        ],
      ),
    );
  }
}


// class SettingsPage extends StatefulWidget {
//   final bool darkMode;
//   final ValueChanged<bool> onDarkModeChanged;

//   const SettingsPage({
//     super.key,
//     required this.darkMode,
//     required this.onDarkModeChanged,
//   });

//   @override
//   State<SettingsPage> createState() => _SettingsPageState();
// }

// class _SettingsPageState extends State<SettingsPage> {
//   late bool _notificationsEnabled = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Settings")),
//       body: ListView(
//         children: [
//           SwitchListTile(
//             title: const Text('Enable Notifications'),
//             value: _notificationsEnabled,
//             onChanged: (val) {
//               setState(() => _notificationsEnabled = val);
//             },
//           ),
//           SwitchListTile(
//             title: const Text('Dark Mode'),
//             value: widget.darkMode,
//             onChanged: (val) {
//               widget.onDarkModeChanged(val);
//             },
//           ),
//           // ... other ListTiles ...
//         ],
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';

// class SettingsPage extends StatelessWidget {
//   final bool darkMode;
//   final ValueChanged<bool> onDarkModeChanged;

//   const SettingsPage({
//     super.key,
//     required this.darkMode,
//     required this.onDarkModeChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Settings')),
//       body: ListView(
//         children: [
//           SwitchListTile(
//             title: const Text('Dark Mode'),
//             value: darkMode,
//             onChanged: onDarkModeChanged,
//           ),
//         ],
//       ),
//     );
//   }
// }
