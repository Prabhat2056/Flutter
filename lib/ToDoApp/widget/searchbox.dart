// import 'package:flutter/material.dart';

// class SearchBox extends StatelessWidget {
//   const SearchBox({super.key});

//   @override 
//    Widget searchBox() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: TextField(
//         onChanged: (value) => _runFilter(value), // Call the filter function on text change
//         decoration: InputDecoration(
//           contentPadding: const EdgeInsets.all(10),
//           border: InputBorder.none,
//           prefixIcon: const Icon(
//             Icons.search,
//             color: Color.fromARGB(255, 181, 169, 169),
//             size: 20,
//           ),
//           prefixIconConstraints: const BoxConstraints(
//             minWidth: 40,
//             minHeight: 40,
//           ),
//           hintText: 'Search',
//           hintStyle: const TextStyle(color: Color.fromARGB(255, 181, 169, 169)),
//         ),
//       ),
//     );
//   }
  
  
// }