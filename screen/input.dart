import 'package:contact_manager/blueprint.dart';
import 'package:material_ui/material_ui.dart';


class InputScreen extends StatefulWidget {
  const InputScreen({this.existing, super.key});
  final Blueprint? existing;


  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final key = GlobalKey<FormState>();

  void onCancel() {
    Navigator.of(context).pop();
  }

  void onSave() {
if(key.currentState!.validate()){
  key.currentState!.save();
    Navigator.of(context).pop(
      Blueprint(id: widget.existing?.id, name: enteredName!, number: enteredNumber!),
    );

}

  }

  String? enteredName;
  String? enteredNumber;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add to Contacts')),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: key,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(hint: Text('Add Name')),
                onSaved: (name) => enteredName = name!,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return ' Enter a valid name!';
                  }
                  return null;
                },
                keyboardType: TextInputType.name,
              ),
              TextFormField(
                maxLength: 10,
                onSaved: (number) => enteredNumber = number!.trim(),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty ||
                      int.tryParse(value) == null ||int.tryParse(value)! <=0||value.trim().length!=10                  ) {
                    return 'Enter a valid no.';
                  }
                  return null;
                },
                // initialValue: '+91 ',
                decoration: InputDecoration(hint: Text('Add Mobile No.')),keyboardType: TextInputType.number,
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: 
                      onCancel,
                    
                    child: Text('Cancel'),
                  ),
                  ElevatedButton(onPressed: onSave, child: Text('Save')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
