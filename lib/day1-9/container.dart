import "package:flutter/material.dart";

void main() {
  runApp(const MyContainerApp());
}

class MyContainerApp extends StatelessWidget {
  const MyContainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Container Example',
      home: Scaffold(
        appBar: AppBar(title: const Text('Container Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              
            
            child: Row(
              mainAxisSize: MainAxisSize.min,
             
              children: [Icon(Icons.star), 
              SizedBox(width: 20),
              Text('Favorites', textAlign: TextAlign.center)]),
          ),
          const SizedBox(height: 20),

          // child: Column(
          //   crossAxisAlignment: CrossAxisAlignment.center,
          //   children: [
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
                alignment: Alignment.center,
                child: const Text(
                  'Hello, Container!',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
                alignment: Alignment.center,
                child: const Text(
                  'Hello, Container!',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
            ],
            
          ),
        ),
    ),
    );
    
  }
}
