import 'package:material_ui/material_ui.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final key = GlobalKey<FormState>();

  void onCancel(BuildContext context) {
    Navigator.of(context).pop();
  }

  void onSave(BuildContext context) {

    
    Navigator.of(context).pop();
  }

  String? enteredName;
  int? enteredNumber;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add to Contacts')),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(hint: Text('Add Name')),
              onSaved: (name) => enteredName = name!,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return ' Enter name to add to contacts !';
                }
                return null;
              },
              keyboardType: TextInputType.name,
            ),
            TextFormField(
              onSaved: (number) => enteredNumber = int.tryParse(number!),
              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty ||
                    int.tryParse(value) == null ||
                    int.tryParse(value)! < 10 ||
                    int.tryParse(value)! > 10) {
                  return 'Enter a valid no.';
                }
                return null;
              },
              initialValue: '+91 ',
              decoration: InputDecoration(hint: Text('Add Mobile No.')),keyboardType: TextInputType.number,
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    onCancel(context);
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(onPressed: () {}, child: Text('Save')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
