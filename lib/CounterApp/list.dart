import 'package:first_app/ToDoApp/todo.dart';
import 'package:flutter/material.dart';

class MyList extends StatelessWidget {
  final ToDo todo;
  final onToDoChanged;
  final onDeleteItem;
  const MyList({Key? key, required this.todo, required this.onToDoChanged, required this.onDeleteItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:EdgeInsets.only(bottom: 20),
      child: ListTile(
        onTap: () {
          onToDoChanged(todo);
          ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Task clicked')));
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 5.0),
        tileColor: Colors.white,
        leading: Icon(
          todo.isDone ? Icons.check_box : Icons.check_box_outline_blank, 
          color: Colors.lightBlue),
        title: Text(
          todo.todoText ?? '',
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            decoration: todo.isDone? TextDecoration.lineThrough : null,

          ),
        ),
        trailing: Container(
          // padding: EdgeInsets.all(0),
          // margin:EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: IconButton(
            icon: Icon(Icons.delete),
            color: Colors.white,
            iconSize: 20.0,
           
            onPressed: () {
              ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Task deleted')));
              // Add delete functionality here
              onDeleteItem(todo.id);
            },
          ),
        ),
      )
    );
  }
}