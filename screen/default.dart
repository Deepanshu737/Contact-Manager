import 'package:contact_manager/blueprint.dart';
import 'package:contact_manager/screen/Input.dart';
import 'package:contact_manager/widgets/card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:contact_manager/database/data_storage.dart';
class DefaultScreen extends StatefulWidget {
  const DefaultScreen({super.key});

  @override
  State<DefaultScreen> createState() => _DefaultScreenState();
}

class _DefaultScreenState extends State<DefaultScreen> {
  final List<Blueprint> contact = [];

  @override
void initState() {
  super.initState();
  _load();
}

Future<void> _load() async {
  final data = await DataStorage.instance.getAll();
  if (!mounted) return;
  setState(() {
    contact
      ..clear()
      ..addAll(data);
  });
}
  final TextEditingController _searchController = TextEditingController();
  String name = '';
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void onAdd() async {
  final result = await Navigator.of(context)
      .push<Blueprint>(MaterialPageRoute(builder: (ctx) => InputScreen()));

  if (result != null) {
    try {
      await DataStorage.instance.insert(result);
      await _load();
    } catch (e, st) {
      debugPrint('DB ERROR: $e\n$st');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Save failed: $e')));
    }
  }
}


  void onSearch() {
    setState(() {
      name = _searchController.text.trim();
    });
  }

  void onDelete(Blueprint item) async {
  if (item.id == null) return;
  await DataStorage.instance.delete(item.id!);
  await _load();
}
 void onEdit(Blueprint item) async {
  final result = await Navigator.of(context).push<Blueprint>(
    MaterialPageRoute(builder: (ctx) => InputScreen(existing: item)),
  );

  if (result != null) {
    await DataStorage.instance.update(result);
    await _load();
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
            ? const Center(child: Text('No contacts yet !'))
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
