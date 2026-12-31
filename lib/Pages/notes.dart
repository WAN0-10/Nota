import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_v1/Utilities/Notes%20Utilities/note_viewer.dart';
import 'package:notes_v1/Utilities/Notes%20Utilities/notes_dialogue_box.dart';
import 'package:notes_v1/Utilities/Notes%20Utilities/notes_tile.dart';
import 'package:notes_v1/data/notes_database.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  //reference the hive box
  final _myBox = Hive.box('myBox');
  NotesDatabase db = NotesDatabase();

  // Track the current note index being edited

  @override
  void initState() {
    // if this is the first time ever opening the app, then create default data
    if (_myBox.get('NOTES') == null) {
      db.createInitialData();
    } else {
      // there already exists data
      db.loadData();
    }

    super.initState();
  }

  //text controller
  final _notename = TextEditingController();
  final _note = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Color _selectedCategory = Colors.blue;
  final _search = TextEditingController();
  String _filter = 'All';

  //save new note
  void saveNewNote() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        db.notes.add([_notename.text, _note.text, _selectedCategory]);
        _notename.clear();
        _note.clear();
        _selectedCategory = Colors.blue; // Reset to default
      });
      Navigator.of(context).pop();
      db.updateDatabase();
    }
  }

  //save edited note
  void editedNote(int index) {
    setState(() {
      db.notes[index] = [_notename.text, _note.text, _selectedCategory];
    });
    Navigator.of(context).pop();
    db.updateDatabase();
  }

  // Category change callback
  void onCategoryChanged(Color category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  //create new note
  void createNewNote() {
    showDialog(
      context: context,
      builder: (context) {
        return NotesBox(
          note: _note,
          noteName: _notename,
          onSave: saveNewNote,
          onCancel: () => Navigator.of(context).pop(),
          selectedCategory: _selectedCategory,
          onCategoryChanged: onCategoryChanged,
          formKey: _formKey,
        );
      },
    );
    db.updateDatabase();
  }

  void deleteNote(int index) {
    setState(() {
      db.notes.removeAt(index);
    });
    db.updateDatabase();
  }

  void showViewer(int index) {
    // Store the selected note data for editing and track the index
    _notename.text = db.notes[index][0];
    _note.text = db.notes[index][1];
    _selectedCategory = db.notes[index][2];

    showDialog(
      context: context,
      builder: (context) {
        return NoteViewer(
          noteName: _notename,
          note: _note,
          selectedCategory: _selectedCategory,
          index: index,
          onSave: editedNote,
          onCancel: () => Navigator.of(context).pop(),
          onDelete: () {
            deleteNote(index);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = db.notes.asMap().entries.where((entry) {
      final name = entry.value[0].toString().toLowerCase();
      final text = entry.value[1].toString().toLowerCase();
      final category = entry.value[2] as Color;
      final categoryName = category == Colors.purple ? 'Personal' : category == Colors.green ? 'Work' : category == Colors.orange ? 'Important' : category == Colors.red ? 'Urgent' : 'Other';
      return (_filter == 'All' || categoryName == _filter) && (name.contains(_search.text.toLowerCase()) || text.contains(_search.text.toLowerCase()));
    }).toList();
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      //Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: createNewNote,
        child: Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
        child: Column(children: [
          Text('Notes', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('Ideas, reminders and thoughts, all in one calm place.', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62))),
          const SizedBox(height: 20),
          TextField(controller: _search, onChanged: (_) => setState(() {}), decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search notes')),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Personal', 'Work', 'Important', 'Urgent', 'Other']
                  .map((f) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(f),
                          selected: _filter == f,
                          onSelected: (_) => setState(() => _filter = f),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: filtered.isEmpty
              ? const Center(child: Text('No notes match this view.'))
              : LayoutBuilder(builder: (_, c) {
                  final columns = c.maxWidth < 600 ? 1 : c.maxWidth < 950 ? 2 : 3;
                  return GridView.builder(itemCount: filtered.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 1.15), itemBuilder: (_, i) {
                    final index = filtered[i].key;
                    return GestureDetector(onTap: () => showViewer(index), child: NotesTile(noteName: db.notes[index][0], preview: db.notes[index][1], category: db.notes[index][2]));
                  });
                })),
        ]),
      ),
    );
  }
}
