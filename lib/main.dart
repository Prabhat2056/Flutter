import 'package:flutter/material.dart';

void main() {
  runApp(const ToDoApp());
}

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class Task {
  final String title;
  final bool completed;

  Task({required this.title, this.completed = false});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum FilterOption { all, pending, completed }

class _HomePageState extends State<HomePage> {
  List<Task> tasks = [
    Task(title: 'Buy groceries'),
    Task(title: 'Walk the dog'),
    Task(title: 'Call Mom', completed: true),
    Task(title: 'Write Flutter app'),
  ];

  FilterOption _filter = FilterOption.all;
  String _searchQuery = '';

  void _addTask(String title) {
    setState(() {
      tasks.add(Task(title: title));
    });
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      tasks[index] = Task(title: tasks[index].title, completed: !tasks[index].completed);
    });
  }

  List<Task> get _filteredTasks {
    var filtered = tasks.where((task) {
      switch (_filter) {
        case FilterOption.pending:
          return !task.completed;
        case FilterOption.completed:
          return task.completed;
        case FilterOption.all:
        return true;
      }
    }).toList();

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((task) => task.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
    return filtered;
  }

  void _showAddTaskDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Task'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter task title'),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              _addTask(value.trim());
              Navigator.of(context).pop();
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                _addTask(controller.text.trim());
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ToDo App'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search tasks...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ToggleButtons(
              isSelected: [
                _filter == FilterOption.all,
                _filter == FilterOption.pending,
                _filter == FilterOption.completed,
              ],
              onPressed: (index) {
                setState(() {
                  _filter = FilterOption.values[index];
                });
              },
              borderRadius: BorderRadius.circular(8),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('All'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Pending'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Completed'),
                ),
              ],
            ),
          ),

          // Task List
          Expanded(
            child: _filteredTasks.isEmpty
                ? const Center(child: Text('No tasks found.'))
                : ListView.builder(
                    itemCount: _filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = _filteredTasks[index];
                      final originalIndex = tasks.indexOf(task);

                      return ListTile(
                        leading: Checkbox(
                          value: task.completed,
                          onChanged: (value) => _toggleTaskCompletion(originalIndex),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.completed ? TextDecoration.lineThrough : null,
                            color: task.completed ? Colors.grey : Colors.black,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
