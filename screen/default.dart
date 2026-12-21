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
  final List<Blueprint> contact = [];
  final TextEditingController _searchController = TextEditingController();
  String name = '';
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void onAdd() async {
    final result = await Navigator.of(context)
        .push(MaterialPageRoute(builder: (ctx) => InputScreen()));

    if (result != null) {
      setState(() {
        contact.add(result);
      });
    }
  }

  void onSearch() {
    setState(() {
      name = _searchController.text.trim();
    });
  }

  void onDelete(Blueprint item) {
    setState(() {
      contact.remove(item);
    });
  }

  void onEdit(Blueprint item) async {
    final result = await Navigator.of(context)
        .push(MaterialPageRoute(builder: (ctx) => InputScreen()));

    if (result != null) {
      setState(() {
        final i = contact.indexOf(item);
        if (i != -1) contact[i] = result;
      });
    }
  }

  List<Blueprint> get filtered {
    if (name.isEmpty) return contact;
    return contact
        .where((c) => c.name.toLowerCase().contains(name.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final contact = filtered;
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
          onPressed: onSearch,
          icon: Icon(Icons.search),
          label: TextFormField(
            controller: _searchController,
            onChanged: (name) =>
                onSearch(), // live search; remove if you want button-only
            onSaved: (name) => onSearch(),
            decoration: InputDecoration(
              border: InputBorder.none,
              hint: Text('Search Contacts'),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: contact.isEmpty
            ? const Center(child: Text('Not Found !'))
            : ListView.builder(
                itemCount: contact.length,
                itemBuilder: (ctx, index) => CardWidget(
                  data: contact[index],
                  onDelete: () => onDelete(contact[index]),
                  onEdit: () => onEdit(contact[index]),
                ),
              ),
      ),
    );
  }
}
