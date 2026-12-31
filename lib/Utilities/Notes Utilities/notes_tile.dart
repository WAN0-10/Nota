import 'package:material_ui/material_ui.dart';

class NotesTile extends StatefulWidget {
  final noteName, preview;
  final category;

  const NotesTile({
    super.key,
    required this.noteName,
    required this.preview,
    required this.category,
  });

  @override
  State<NotesTile> createState() => _NotesTileState();
}

class _NotesTileState extends State<NotesTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: widget.category.withValues(alpha: .14), borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.category.withValues(alpha: .22))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Container(width: 10, height: 10, decoration: BoxDecoration(color: widget.category, shape: BoxShape.circle)), const SizedBox(width: 8), Expanded(child: Text(widget.noteName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)))]),
        const SizedBox(height: 14),
        Expanded(child: Text(widget.preview, maxLines: 7, overflow: TextOverflow.ellipsis, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .68), height: 1.45))),
        const SizedBox(height: 10),
        const Row(mainAxisAlignment: MainAxisAlignment.end, children: [Icon(Icons.arrow_outward_rounded, size: 18)]),
      ]),
    );
  }
}
