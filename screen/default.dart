import 'package:contact_manager/blueprint.dart';
import 'package:contact_manager/screen/Input.dart';
import 'package:contact_manager/widgets/card.dart';
import 'package:material_ui/material_ui.dart';

class DefaultScreen extends StatefulWidget {
  const DefaultScreen({super.key});

  @override
  State<DefaultScreen> createState() => _DefaultScreenState();
}

class _DefaultScreenState extends State<DefaultScreen> {

  final List<Blueprint> contact=[];
  void onAdd()async{
   final result=await Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>InputScreen()));
  
if(result!=null){
  setState((){contact.add(result);});
}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Padding(
        padding: const EdgeInsets.only(left: 300.0, bottom: 30),
        child: ElevatedButton(
          onPressed: onAdd,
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
      child: ListView.builder(itemCount:contact.length,itemBuilder: (ctx,index)=>CardWidget(data:contact[index]))
    ));
  }
}
