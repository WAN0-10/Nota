import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class Dashboard extends StatelessWidget {
  final void Function(int) onNavigate;
  const Dashboard({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('myBox');
    final todos = (box.get('TODOLIST') as List?) ?? [];
    final notes = (box.get('NOTES') as List?) ?? [];
    final entries = (box.get('DIARYENTRIES') as List?) ?? [];
    final done = todos.where((item) => item[1] == true).length;
    final progress = todos.isEmpty ? 0.0 : done / todos.length;
    final now = DateTime.now();
    final greeting = now.hour < 12
        ? 'Good morning'
        : now.hour < 18
        ? 'Good afternoon'
        : 'Good evening';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting.',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                DateFormat('EEEE, d MMMM').format(now),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62),
                ),
              ),
              const SizedBox(height: 28),
              LayoutBuilder(
                builder: (_, constraints) {
                  final compact = constraints.maxWidth < 700;
                  final cards = [
                    _StatCard(
                      icon: Icons.check_circle_outline,
                      label: 'Tasks completed',
                      value: '$done/${todos.length}',
                      color: const Color(0xFF1F6D4D),
                    ),
                    _StatCard(
                      icon: Icons.edit_note_outlined,
                      label: 'Saved notes',
                      value: '${notes.length}',
                      color: const Color(0xFF6F58C9),
                    ),
                    _StatCard(
                      icon: Icons.auto_stories_outlined,
                      label: 'Journal entries',
                      value: '${entries.length}',
                      color: const Color(0xFFD6843A),
                    ),
                  ];
                  return compact
                      ? Column(children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: c)).toList())
                      : Row(children: cards.map((c) => Expanded(child: Padding(padding: const EdgeInsets.only(right: 12), child: c))).toList());
                },
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (_, constraints) {
                  final progressCard = _ProgressCard(progress: progress, done: done, total: todos.length);
                  final quickCard = _QuickActions(onNavigate: onNavigate);
                  if (constraints.maxWidth < 760) {
                    return Column(children: [progressCard, const SizedBox(height: 16), quickCard]);
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: progressCard),
                      const SizedBox(width: 16),
                      Expanded(flex: 4, child: quickCard),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(color: color.withValues(alpha: .10), borderRadius: BorderRadius.circular(24)),
    child: Row(children: [
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: Colors.white)),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
        Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62))),
      ])),
    ]),
  );
}

class _ProgressCard extends StatelessWidget {
  final double progress;
  final int done;
  final int total;
  const _ProgressCard({required this.progress, required this.done, required this.total});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(28)),
    child: Row(children: [
      SizedBox(width: 110, height: 110, child: Stack(alignment: Alignment.center, children: [
        CircularProgressIndicator(value: progress, strokeWidth: 12, backgroundColor: const Color(0xFFE2E8E3), color: const Color(0xFF1F6D4D)),
        Text('${(progress * 100).round()}%', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      ])),
      const SizedBox(width: 24),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Today’s momentum', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(total == 0 ? 'Add a task to begin your day.' : '$done of $total tasks completed. ${progress == 1 ? 'Beautiful work.' : 'Keep the rhythm going.'}', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .62))),
      ])),
    ]),
  );
}

class _QuickActions extends StatelessWidget {
  final void Function(int) onNavigate;
  const _QuickActions({required this.onNavigate});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(color: const Color(0xFF17211B), borderRadius: BorderRadius.circular(28)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Quick jump', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
      const SizedBox(height: 14),
      _ActionButton(icon: Icons.checklist_rounded, label: 'Open tasks', onTap: () => onNavigate(1)),
      _ActionButton(icon: Icons.note_add_outlined, label: 'Browse notes', onTap: () => onNavigate(2)),
      _ActionButton(icon: Icons.edit_calendar_outlined, label: 'Write journal', onTap: () => onNavigate(0)),
    ]),
  );
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(14), child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: .08), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [Icon(icon, color: const Color(0xFFB9D66B)), const SizedBox(width: 12), Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), const Spacer(), const Icon(Icons.arrow_forward_rounded, color: Colors.white54, size: 18)]),
    )),
  );
}
