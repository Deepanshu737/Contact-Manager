import 'package:material_ui/material_ui.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({required this.name, super.key});
  final String name;
  @override
  Widget build(BuildContext context) {
    return Card(
      key: key,
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.only(left: 5),
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Icon(Icons.person),
          ),
          SizedBox(width: 20),
          Text(name),
          Spacer(),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            // onSelected: (String action) {
            //   if (action == 'edit') {
            //     onEdit();
            //   } else if (action == 'delete') {
            //     onDelete();
            //   }
            // },
            itemBuilder: (BuildContext context) => const <PopupMenuEntry>[
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 20),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
