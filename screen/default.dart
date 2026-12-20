import 'package:contact_manager/screen/Input.dart';
import 'package:contact_manager/widgets/card.dart';
import 'package:material_ui/material_ui.dart';

class DefaultScreen extends StatelessWidget {
  const DefaultScreen({super.key});

  void onAdd(BuildContext ctx){
    Navigator.of(ctx).push(MaterialPageRoute(builder: (ctx)=>InputScreen()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Padding(
        padding: const EdgeInsets.only(left: 300.0, bottom: 30),
        child: ElevatedButton(
          onPressed: (){onAdd(context);},
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            padding: EdgeInsets.all(7),
          ),
          child: Icon(Icons.person_add_alt_rounded, size: 40),
        ),
      ),
      appBar: AppBar(
        title: ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(Icons.search),
          label: TextFormField(
            decoration: InputDecoration(
              border: InputBorder.none,
              hint: Text('Search Contacts'),
            ),
          ),
        ),
      ),
    body:Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView(children: [
        Text('Contacts'),CardWidget(name: 'name')

      ],),
    ));
  }
}
