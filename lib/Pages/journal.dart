import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_v1/Utilities/Journal%20Utilities/journal_dialogue.dart';
import 'package:notes_v1/Utilities/Journal%20Utilities/journal_tile.dart';
import 'package:notes_v1/data/journal_database.dart';

class Journal extends StatefulWidget {
  const Journal({super.key});

  @override
  State<Journal> createState() => _JournalState();
}

class _JournalState extends State<Journal> {
  //reference the hive box
  final _myBox = Hive.box('myBox');
  JournalDatabase db = JournalDatabase();

  @override
  void initState() {
    // if this is the first time ever opening the app, then create default data
    if (_myBox.get('DIARYENTRIES') == null) {
      db.createInitialData();
    } else {
      // there already exists data
      db.loadData();
    }

    super.initState();
  }

  final _entry = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _search = TextEditingController();

  //delete task
  void deleteTask(int index) {
    setState(() {
      db.diaryEntries.removeAt(index);
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final String dayOnly = DateFormat('d').format(now);
    final String monthOnly = DateFormat('MMMM').format(now);

    //save new task
    void saveNewEntry() {
      if (_formKey.currentState!.validate()) {
        setState(() {
          db.diaryEntries.add([dayOnly, monthOnly, _entry.text]);
          _entry.clear();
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
          return JournalDialogue(
            day: dayOnly,
            month: monthOnly,
            controller: _entry,
            formKey: _formKey,
            onSave: saveNewEntry,
            onCancel: () => Navigator.of(context).pop(),
          );
        },
      );
      db.updateDatabase();
    }

    final filtered = db.diaryEntries.asMap().entries.where((e) => e.value[2].toString().toLowerCase().contains(_search.text.toLowerCase())).toList();
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      //Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),

      //body
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
        child: Column(children: [
          Text('Journal', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('A quiet place for the moments that matter.', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62))),
          const SizedBox(height: 20),
          TextField(controller: _search, onChanged: (_) => setState(() {}), decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search journal entries')),
          const SizedBox(height: 14),
          Expanded(child: filtered.isEmpty
              ? const Center(child: Text('No journal entries found.'))
              : ListView.builder(itemCount: filtered.length, itemBuilder: (_, i) {
                  final index = filtered[i].key;
                  return JournalTile(journalEntry: db.diaryEntries[index][2], day: db.diaryEntries[index][0], month: db.diaryEntries[index][1], deleteFunction: (_) => deleteTask(index));
                })),
        ]),
      ),
    );
  }
}
