// import 'package:flutter/material.dart';
// // Import your custom AppBar

// class CalculatorPage extends StatelessWidget {
//   const CalculatorPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text('Calculator Page'));
//   }
// }

import 'package:first_app/JJewellery/custom_appbar.dart';
import 'package:flutter/material.dart';
//import 'custom_appbar.dart'; // import your custom AppBar

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(), // Reused AppBar
      body: Center(
        child: Text("This is CalculatorPage"),
      ),
    );
  }
}