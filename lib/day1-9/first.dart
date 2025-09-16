import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'First Flutter APP',
      
  theme: ThemeData(
    primarySwatch: Colors.green,
    scaffoldBackgroundColor: Colors.white,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color.fromARGB(255, 127, 214, 152), fontSize: 18),
    ),
  ),
  home: const HomeScreen(),
    );
    
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        centerTitle: true,
        titleTextStyle: const TextStyle(
          
          color: Colors.blue
        ),
        backgroundColor: const Color.fromARGB(255, 185, 193, 207),
        
        leading: IconButton(
            onPressed: () {}, 
            icon: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {}, 
              ),
          ),
          actions: [
            IconButton(
              onPressed: () {}, 
              icon: const Icon(Icons.notifications),
            ),
             IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Setting Icon',
            onPressed: () {},
          ), 
          ],
      ),
      body: const Center(
        child: Text('Welcome to Home Screen!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.blue),

        ),
        
        
      ),
       bottomNavigationBar: BottomNavigationBar(
        // currentIndex: _selectedIndex,
        // onTap: _onItemTapped,
        selectedItemColor: Colors.teal.shade800,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calc',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code),
            label: 'QR',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Chart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          
        ],
      ),
    );
  }
}

