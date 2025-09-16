import "package:flutter/material.dart";

void main(){
  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.teal.shade800,
          title: Text('Elevated Button'),
        ),
        body: Center(
          child: Builder( // ✅ This gives the right context for ScaffoldMessenger
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Button Pressed")),
                  );
                },
                  child: Text("Click Me"),
              );
            },
          ),
        ),
      ),
    );
  }
}