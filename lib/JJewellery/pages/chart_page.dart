import 'package:first_app/JJewellery/custom_appbar.dart';
import 'package:flutter/material.dart';


class ChartPage extends StatelessWidget {
  const ChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(), // Reused AppBar
      body: Center(
        child: Text("This is ChartPage"),
      ),
    );
  }
}