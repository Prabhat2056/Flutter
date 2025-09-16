//import 'package:first_app/ToDoApp/list.dart';

class ToDo {
  String? id;
  String? todoText;
  bool isDone;

  ToDo({
    this.id,
    required this.todoText,
    this.isDone = false,
  });

  static List<ToDo> todoList() {
    return [
      ToDo(
        id: '01',
        todoText: 'Complete Flutter project',
        isDone: false,
      ),
      ToDo(
        id: '02',
        todoText: 'Read a book',
        isDone: true,
      ),
      ToDo(
        id: '03',
        todoText: 'Go for a walk',
        isDone: false,
      ),
      ToDo(
        id: '04',
        todoText: 'Prepare dinner',
        isDone: true,
      ),
    ];

  }
}
