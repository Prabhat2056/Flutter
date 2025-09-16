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
          padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                flex:1, 
                child:
                TextField(
                decoration: InputDecoration(
                  labelText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
              ),
                
                ),
              
               SizedBox(height: 20),
               Expanded(flex: 2,
               child: Row(
                 children: [
                   ProductBox(
                    name: "Ring",
                    description: "Gold ring with diamond",
                    price: 2500,
                    image: "asd.jpg", // make sure this file exists in assets/appimages/
                   ),
                   ProductBox(
                name: "Ring",
                description: "Gold ring with diamond",
                price: 2500,
                image: "asd.jpg", // make sure this file exists in assets/appimages/
              ),
               
                 ],
               ),
              
               )
              
              
            ],
          ),
        ),
      ),

      
    );
  }
}

class ProductBox extends StatelessWidget {
  const ProductBox({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });

  final String name;
  final String description;
  final double price;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(description),
          const SizedBox(height: 10),
          Text('\$${price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.green)),
        ],
      ),
    );
  }
}





