import 'package:material_ui/material_ui.dart';
import 'package:notes_v1/Pages/dashboard.dart';
import 'package:notes_v1/Pages/journal.dart';
import 'package:notes_v1/Pages/notes.dart';
import 'package:notes_v1/Pages/todo_list.dart';
import 'package:notes_v1/Utilities/theme_provider.dart';
import 'package:provider/provider.dart';

class Drawers extends StatefulWidget {
  const Drawers({super.key});

  @override
  State<Drawers> createState() => _DrawersState();
}

class _DrawersState extends State<Drawers> {
  int _selectedIndex = 0;
  late final List<_NavPage> _pages = [
    _NavPage('Home', Icons.grid_view_rounded, Dashboard(onNavigate: _navigate)),
    _NavPage('Journal', Icons.auto_stories_outlined, const Journal()),
    _NavPage('Tasks', Icons.checklist_rounded, const TodoList()),
    _NavPage('Notes', Icons.note_alt_outlined, const Notes()),
  ];

  void _navigate(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ThemeProvider>(context);
    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= 760;
      final content = IndexedStack(index: _selectedIndex, children: _pages.map((p) => p.widget).toList());
      return Scaffold(
        appBar: AppBar(
          title: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 34, height: 34, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: BorderRadius.circular(11)), child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 20)),
            const SizedBox(width: 10),
            const Text('Nota', style: TextStyle(fontWeight: FontWeight.w800)),
          ]),
          actions: [
            IconButton(
              tooltip: provider.isDark ? 'Use light theme' : 'Use dark theme',
              onPressed: provider.toggleTheme,
              icon: Icon(provider.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),
        bottomNavigationBar: wide
            ? null
            : NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: _navigate,
                destinations: _pages.map((p) => NavigationDestination(icon: Icon(p.icon), label: p.title)).toList(),
              ),
        body: Row(children: [
          if (wide)
            NavigationRail(
              extended: constraints.maxWidth >= 1050,
              minExtendedWidth: 210,
              backgroundColor: Theme.of(context).colorScheme.surface,
              selectedIndex: _selectedIndex,
              onDestinationSelected: _navigate,
              leading: const SizedBox(height: 18),
              destinations: _pages.map((p) => NavigationRailDestination(icon: Icon(p.icon), selectedIcon: Icon(p.icon, fill: 1), label: Text(p.title))).toList(),
            ),
          if (wide) const VerticalDivider(width: 1),
          Expanded(child: content),
        ]),
      );
    });
  }
}

class _NavPage {
  final String title;
  final IconData icon;
  final Widget widget;
  const _NavPage(this.title, this.icon, this.widget);
}
