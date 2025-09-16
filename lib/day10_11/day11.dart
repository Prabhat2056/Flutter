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
          child: SingleChildScrollView(
            child: Column(children: [
            Container(
              padding:const EdgeInsets.all(16.0),
              color: Colors.blueAccent,
              width: 200.0, 
              height: 200.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text('GeeksForGeeks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text('Flutter App Development',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.purpleAccent,
                  width: 200.0,
                  height: 200.0,
                  child: const Text(
                    'Flutter is an open-source.',
                    style: TextStyle(color: Colors.black87),
                  ),
                ),
          ],)

          )
          
        ),
      ), 
    );
      
    
  }
}
