import 'package:material_ui/material_ui.dart';
import 'package:notes_v1/Utilities/themes.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;
  bool get isDark => _themeData.brightness == Brightness.dark;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    themeData = isDark ? lightMode : darkMode;
  }
}
//video time 06:35