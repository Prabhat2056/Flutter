import 'package:flutter/material.dart';

void main() {
  runApp(const LayoutDemoApp());
}

class LayoutDemoApp extends StatelessWidget {
  const LayoutDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Layout Demo'), centerTitle: true),

        body: Padding(
          padding: EdgeInsets.all(80),
          child: Stack(

            //Custom Layouts in Cards or Screens
            // children: [
            //   Container(height: 200, color: Colors.blue),
            //   Positioned(
            //     top: 50,
            //     left: 30,
            //     child: Text('Title on top of background'),
            //   ),
            // ],

            //Profile Pictures with Edit Button
            // children: [
            //   CircleAvatar(
            //     radius: 50,
            //     backgroundImage: AssetImage('image/asd.jpg'),
            //   ),
            //   Positioned(
            //     bottom: 0,
            //     right: 0,

            //     child: Icon(Icons.edit, color: Colors.blue, size: 30),
            //   ),
            // ],

            // Overlapping Widgets
            // children: [
            //   Image.asset('image/asd.jpg'),
            //   Positioned(
            //     bottom: 20,
            //     left: 20,
            //     child: Text(
            //       'Overlay Text',
            //       style: TextStyle(color: Colors.white),
            //     ),
            //   ),
            // ],

            //Badge,icons,labels
            // children: [
            //   Icon(Icons.notifications, size: 40),
            //   Positioned(
            //     right: 0,
            //     child: CircleAvatar(
            //       radius: 8,
            //       backgroundColor: Colors.red,
            //       child: Text('3', style: TextStyle(fontSize: 10)),
            //     ),
            //   ),
            // ],
          ),
        ),
      ),
    );
  }
}
