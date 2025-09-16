import 'package:first_app/JJewellery/custom_appbar.dart';
import 'package:flutter/material.dart';


class QrPage extends StatelessWidget {
  const QrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(), // Reused AppBar
      body: Center(
        child: Text("This is QrPage"),
      ),
    );
  }
}