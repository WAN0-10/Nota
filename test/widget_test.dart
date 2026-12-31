import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_v1/main.dart';
import 'package:notes_v1/Utilities/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Nota opens on the dashboard', (tester) async {
    await Hive.initFlutter();
    await Hive.openBox('myBox');
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Nota'), findsOneWidget);
    expect(find.text('Quick jump'), findsOneWidget);
    await Hive.box('myBox').close();
  });
}
