
import 'package:contact_manager/screen/default.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark(
          brightness: Brightness.dark,
          surface: const Color.fromARGB(255, 68, 67, 67),
        ),
      ),
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          surface: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      home: DefaultScreen(),
    ),
  );
}
