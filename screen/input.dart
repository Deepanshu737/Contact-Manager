
import 'package:material_ui/material_ui.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add to Contacts')),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            TextFormField(decoration: InputDecoration(hint: Text('Add Name'))),
            TextFormField(
              initialValue: '+91 ',
              decoration: InputDecoration(hint: Text('Add Mobile No.')),
            ),
            Row(
              children: [
                TextButton(onPressed: () {}, child: Text('Cancel')),
                ElevatedButton(onPressed: () {}, child: Text('Save')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
