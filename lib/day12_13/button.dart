import 'package:flutter/material.dart';
void main() {
    runApp(RunMyApp());
}

class RunMyApp extends StatelessWidget {
    const RunMyApp({super.key});
    
    @override
    Widget build(BuildContext context) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          home: Scaffold(
    appBar: AppBar(
      centerTitle: true,
      backgroundColor: Colors.teal.shade800,
      
        title: Text('MultiLine TextField'),
    ),
    body: Padding(
        padding: EdgeInsets.all(16.0),
        child: TextField(
            keyboardType: TextInputType.multiline,
            minLines: 1, //Normal textInputField will be displayed
            maxLines: 5, // when user presses enter it will adapt to it
        ),
    ),
),
        );
    }
}