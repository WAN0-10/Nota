import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_v1/Utilities/ToDo%20List%20Utilities/todo_dialogue_box.dart';
import 'package:notes_v1/Utilities/ToDo%20List%20Utilities/todo_tile.dart';
import 'package:notes_v1/data/todo_database.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  //reference the hive box
  final _myBox = Hive.box('myBox');
  ToDoDataBase db = ToDoDataBase();

  @override
  void initState() {
    // if this is the first time ever opening the app, then create default data
    if (_myBox.get('TODOLIST') == null) {
      db.createInitialData();
    } else {
      // there already exists data
      db.loadData();
    }

    super.initState();
  }

  //text controller
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _search = TextEditingController();

  //checkbox was tapped
  void checkboxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDatabase();
  }

  //save new task
  void saveNewTask() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        db.toDoList.add([_controller.text, false]);
        _controller.clear();
      });
      Navigator.of(context).pop();
      db.updateDatabase();
    }
  }

  //create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogueBox(
          controller: _controller,
          formKey: _formKey,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
    db.updateDatabase();
  }

  //delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    final done = db.toDoList.where((item) => item[1] == true).length;
    final progress = db.toDoList.isEmpty ? 0.0 : done / db.toDoList.length;
    final filtered = db.toDoList.asMap().entries.where((e) => e.value[0].toString().toLowerCase().contains(_search.text.toLowerCase())).toList();
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      //Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),

      //Body
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
        child: Column(children: [
          Text('Tasks', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('Make progress visible, one task at a time.', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62))),
          const SizedBox(height: 20),
          Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(22)), child: Row(children: [
            SizedBox(width: 62, height: 62, child: CircularProgressIndicator(value: progress, strokeWidth: 7, backgroundColor: const Color(0xFFE2E8E3), color: const Color(0xFF1F6D4D))),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('$done of ${db.toDoList.length} complete', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)), Text(progress == 1 && db.toDoList.isNotEmpty ? 'Everything is done.' : 'Keep moving forward.', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62)))])),
          ])),
          const SizedBox(height: 14),
          TextField(controller: _search, onChanged: (_) => setState(() {}), decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search tasks')),
          const SizedBox(height: 14),
          Expanded(child: filtered.isEmpty
              ? const Center(child: Text('No tasks found.'))
              : ListView.builder(itemCount: filtered.length, itemBuilder: (_, i) {
                  final index = filtered[i].key;
                  return TodoTile(taskName: db.toDoList[index][0], taskCompleted: db.toDoList[index][1], onChanged: (value) => checkboxChanged(value, index), deleteFunction: (_) => deleteTask(index));
                })),
        ]),
      ),
    );
  }
}
