import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
} 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SetState Example',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SetState Example')),
      body: Center(child: CounterWidget()),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _count =0;

  void _increment(){
    setState((){
      _count= _count + 2;
    });
  }

  void _decrement(){
    setState((){
      _count = _count - 2;
      if (_count < 0){
        _count = 0;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('Count: $_count', style: TextStyle(fontSize: 24))),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: _increment,
          child: Text('Increment', style: TextStyle(fontSize: 18)),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _decrement,
          child: Text('Decrement', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}