import 'package:material_ui/material_ui.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class JournalTile extends StatelessWidget {
  final journalEntry;
  final day;
  final month;
  Function(BuildContext)? deleteFunction;

  JournalTile({
    super.key,
    required this.journalEntry,
    required this.day,
    required this.month,
    required this.deleteFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ],
        ),

        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              //Day
              Center(
                child: Column(
                  children: [
                    Text(
                      "$day",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      month.substring(0, 3),

                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62),
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),
              Container(
                height: 50, // Explicitly define the height
                width: 2, // The line's thickness
                color: Theme.of(context).colorScheme.primary.withValues(alpha: .35),
              ),
              const SizedBox(width: 12),
              //Entry name
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(bottom: 2),
                  child: Text(journalEntry, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(height: 1.45)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
