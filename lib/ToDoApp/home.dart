

import "package:first_app/ToDoApp/widget/profile.dart";
import "package:flutter/material.dart";
import "package:first_app/CounterApp/list.dart";
import "package:first_app/ToDoApp/todo.dart";

import "widget/menu.dart";

// void main() {
//   runApp(const ToDoApp());
// }

// class ToDoApp extends StatelessWidget {
//   const ToDoApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'To Do App',
//       home: HomePage(),
//     );
//   }
// }



class HomePage extends StatefulWidget {
   const HomePage({super.key});

   @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final todoList = ToDo.todoList();
  List<ToDo> _foundToDo = []; // List to hold the found ToDo items
  final _todoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _foundToDo = todoList; // Initialize the found list with all ToDo items
  }

  void _handleToDoChange(ToDo todo) {
    // Handle the change in ToDo item state
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  void _deleteToDoItem(String id) {
    // Handle the deletion of a ToDo item
    setState(() {
      todoList.removeWhere((item) => item.id == id);
    });
  }

  void _addToDoItem(String todoText) {
    // Add a new ToDo item
    if (todoText.isNotEmpty) {
      setState(() {
        todoList.add(ToDo(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          todoText: todoText,
        ));
        _todoController.clear(); // Clear the input field after adding
      });

    }
  }

  void _runFilter(String enteredKeyword) {
    // Filter the ToDo items based on the search keyword
    List<ToDo> results = [];
    if (enteredKeyword.isEmpty) {
      results = todoList;
    } else {
      results = todoList
          .where((todo) => todo.todoText!.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      _foundToDo = results; // Update the found list with the filtered results
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 231, 236),
      //drawer: const MenuPage(), // when clicked on menu icon, it will open the drawer
      appBar: AppBar(
        title: const Text('Todo App'),
        backgroundColor: Colors.lightBlue,
        centerTitle: true,

        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // ✅ Opens drawer
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menu clicked')),
              );
            },
          ),
        ),

        
        // leading: IconButton(
        //   icon: const Icon(Icons.menu),
        //   onPressed: () {
        //     Scaffold.of(context).openDrawer();
        //     // Handle menu action
        //     ScaffoldMessenger.of(
        //       context,
        //     ).showSnackBar(const SnackBar(content: Text('Menu clicked')));
        //   },
          
          
        
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // // Handle search action show message
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Notification clicked')));
            },
          ),
          SizedBox(width: 10),

          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile clicked')),
                );

                // Navigate to ProfilePage when the avatar is tapped
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage()),
                );
                
              },
              child: const CircleAvatar(
                backgroundImage: AssetImage(
                  'image/asd.jpg',
                ), // 👈 Your image path
                radius: 18,
              ),
            ),
          ),
        ],
      ),
      drawer: const MenuPage(),

      body: Stack(
        children: [
          Container(
            margin: EdgeInsets.all(1),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                searchBox(),  // 95-116 ko codes lai searchBox ma rakheko searchBox widget lai bahira lageko
                Expanded(
                  child: ListView(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 20, bottom: 20),
                        child: Text(
                          'All Activities',
                          style: TextStyle(
                            fontSize: 20,
                            decoration: TextDecoration.underline,
                            decorationThickness: 2,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),


                      for (ToDo todo in _foundToDo.reversed) // Loop through the filtered todo items
                      MyList(todo: todo,
                      onToDoChanged: _handleToDoChange, // Callback to handle todo change
                      onDeleteItem: _deleteToDoItem, // Callback to handle todo deletion
                      
                      ), // Using MyList widget to display each todo item
                      
                    ],
                  ),
                ),
          
                // Container(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(25),
                //   ),
                //   child: TextField(
                //     decoration: InputDecoration(
                //       contentPadding: EdgeInsets.all(10),
                //       border: InputBorder.none,
                //       prefixIcon: Icon(Icons.search, color: const Color.fromARGB(255, 181, 169, 169), size: 20),
                //       prefixIconConstraints: BoxConstraints(
                //         minWidth: 40,
                //         minHeight: 40,
                //       ),
                //       hintText: 'Search' ,
                //       hintStyle: TextStyle(
                //         color: const Color.fromARGB(255, 181, 169, 169),
                //       ),
                //     ),
                //   ),
                // )
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(children: [
              Expanded(child: Container(
                margin: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: 40,

                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: TextField(
                  controller: _todoController,
                  decoration: InputDecoration(
                    hintText: 'Add a new task',
                    border: InputBorder.none,
                    //contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                )
              ),
              ),
              Container(
                margin:EdgeInsets.only(
                  right: 20,
                  bottom: 40,
                ),
                child: ElevatedButton( 
                  onPressed: () {
                    _addToDoItem( _todoController.text);
                    
                  },
                  style: ElevatedButton.styleFrom(
                    //shape: CircleBorder(),
                    //padding: EdgeInsets.all(20),
                    backgroundColor: Colors.lightBlue, // Background color
                    minimumSize: Size(60, 60), // Button size
                    elevation: 10,
                    //onPrimary: Colors.white, // Text color
                  ), 
                  child: Text('+', style: TextStyle(
                    fontSize: 30),
                  ),
                ),
              ),
            ])
          )
        ],
      ),
    );
  }
//


  Widget searchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        onChanged: (value) => _runFilter(value), // Call the filter function on text change
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(10),
          border: InputBorder.none,
          prefixIcon: const Icon(
            Icons.search,
            color: Color.fromARGB(255, 181, 169, 169),
            size: 20,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 40,
            minHeight: 40,
          ),
          hintText: 'Search',
          hintStyle: const TextStyle(color: Color.fromARGB(255, 181, 169, 169)),
        ),
      ),
    );
  }
}
