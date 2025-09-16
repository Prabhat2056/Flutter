// import "package:flutter/material.dart";
// import "package:first_app/ToDoApp/list.dart";

// class ActivityApp extends StatefulWidget {
//   const ActivityApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Activity App',
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Activity Tracker'),
//           backgroundColor: Colors.lightBlue,
//         ),
//         body: Stack(
//         children: [
//           Container(
//             margin: EdgeInsets.all(1),
//             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             child: Column(
//               children: [
//                 searchBox(),  // 95-116 ko codes lai searchBox ma rakheko searchBox widget lai bahira lageko
//                 Expanded(
//                   child: ListView(
//                     children: [
//                       Container(
//                         margin: EdgeInsets.only(top: 20, bottom: 20),
//                         child: Text(
//                           'All Activities',
//                           style: TextStyle(
//                             fontSize: 20,
//                             decoration: TextDecoration.underline,
//                             decorationThickness: 2,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),


//                       for (ToDo todo in _foundToDo.reversed) // Loop through the filtered todo items
//                       MyList(todo: todo,
//                       onToDoChanged: _handleToDoChange, // Callback to handle todo change
//                       onDeleteItem: _deleteToDoItem, // Callback to handle todo deletion
                      
//                       ), // Using MyList widget to display each todo item
                      
//                     ],
//                   ),
//                 ),
          
                
//               ],
//             ),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Row(children: [
//               Expanded(child: Container(
//                 margin: EdgeInsets.only(
//                   left: 20,
//                   right: 20,
//                   bottom: 40,

//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(25),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.2),
//                       spreadRadius: 5,
//                       blurRadius: 7,
//                       offset: const Offset(0, 3), // changes position of shadow
//                     ),
//                   ],
//                 ),
//                 child: TextField(
//                   controller: _todoController,
//                   decoration: InputDecoration(
//                     hintText: 'Add a new task',
//                     border: InputBorder.none,
//                     //contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//                   ),
//                 )
//               ),
//               ),
//               Container(
//                 margin:EdgeInsets.only(
//                   right: 20,
//                   bottom: 40,
//                 ),
//                 child: ElevatedButton( 
//                   child: Text('+', style: TextStyle(
//                     fontSize: 30),
//                   ),
//                   onPressed: () {
//                     _addToDoItem( _todoController.text);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     //shape: CircleBorder(),
//                     //padding: EdgeInsets.all(20),
//                     backgroundColor: Colors.lightBlue, // Background color
//                     minimumSize: Size(60, 60), // Button size
//                     elevation: 10,
//                     //onPrimary: Colors.white, // Text color
//                   ),
//                 ),
//               ),
//             ])
//           )
//         ],
//       ),
//       ),
//     );
//   }
// }
