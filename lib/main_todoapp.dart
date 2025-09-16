// ToDoApp main page

import "package:flutter/material.dart";
//import "package:first_app/ToDoApp/todoapp.dart";

import "ToDoApp/app.dart";


void main() {
  runApp(const ToDoApp());
}



//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// day 15-16 main page
// import 'package:flutter/material.dart';
// import 'package:first_app/day15-16/second_route.dart';
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: HomeRoute(),
//   ));
// }

// class HomeRoute extends StatelessWidget {
//   const HomeRoute({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Geeks for Geeks'),
//         backgroundColor: Colors.green,
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         child: ElevatedButton(
//             style: ButtonStyle(
//                 backgroundColor: WidgetStateProperty.all(Colors.green),
//                 foregroundColor: WidgetStateProperty.all(Colors.white)),
//             child: const Text('Click Me!'),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const SecondRoute()),
//               );
//             }),
//       ),
//     );
//   }
// }

//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

// import 'package:flutter/material.dart';

// class GoldSilverRow extends StatelessWidget {
//   const GoldSilverRow({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 🧱 सुन - Image - चाँदी Row (Now Top Section)
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: const [
//             Flexible(
//               child: Text(
//                 "सुन",
//                 style: TextStyle(
//                   fontSize: 25,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFFFFD700),
//                 ),
//               ),
//             ),
//             SizedBox(width: 10),
//             Column(
//               children: [
//                 Image(
//                   image: AssetImage('image/jjewellery.jpeg'),
//                   width: 80,
//                   height: 80,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   "J-Jewellery Software",
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                     color: Color.fromARGB(255, 36, 112, 104),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(width: 10),
//             Flexible(
//               child: Text(
//                 "चाँदी",
//                 style: TextStyle(
//                   fontSize: 25,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFFC0C0C0),
//                 ),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 20), // Spacer between sections

//         // 🟨 Gold & Silver Price Info (Now Bottom Section)
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             // Gold Column
//             Column(
//               children: const [
//                 Image(
//                   image: AssetImage('image/gold_bar.png'), // Replace with correct path
//                   width: 60,
//                   height: 60,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   '193600',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFFFFD700), // Golden color
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   '▲ (0)',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),

//             // Vertical Divider
//             Container(
//               height: 80,
//               width: 1,
//               color: Colors.grey.shade400,
//             ),

//             // Silver Column
//             Column(
//               children: const [
//                 Image(
//                   image: AssetImage('image/silver_bar.png'), // Replace with correct path
//                   width: 60,
//                   height: 60,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   '2295',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFFC0C0C0), // Silver color
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   '▲ (5)',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }


