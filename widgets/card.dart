// import 'package:contact_manager/blueprint.dart';
import 'package:material_ui/material_ui.dart';


import 'package:contact_manager/blueprint.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    required this.data,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  final Blueprint data;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(data.name),
        subtitle: Text('+91 ${data.number}'),
        trailing: PopupMenuButton<String>(
          onSelected: (action) {
            if (action == 'delete') onDelete();
            if (action == 'edit') onEdit();
          },
          itemBuilder: (ctx) => const [
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}




      // child: Row(
      //   children: [
      //     Container(
      //       margin: EdgeInsets.only(left: 5),
      //       decoration: BoxDecoration(shape: BoxShape.circle),
      //       child: Icon(Icons.person),
      //     ),
      //     SizedBox(width: 20),
      //     Column(
      //       children: [
      //         Text(data.name),
      //          Text(data.number),
      //       ],
      //     ),

      //     Spacer(),
      //     PopupMenuButton(
      //       icon: const Icon(Icons.more_vert),
      //       // onSelected: (String action) {
      //       //   if (action == 'edit') {
      //       //     onEdit();
      //       //   } else if (action == 'delete') {
      //       //     onDelete();
      //       //   }
      //       // },
      //       itemBuilder: (BuildContext context) => const <PopupMenuEntry>[
      //         PopupMenuItem(
      //           value: 'edit',
      //           child: Row(
      //             children: [
      //               Icon(Icons.edit, size: 20),
      //               SizedBox(width: 8),
      //               Text('Edit'),
      //             ],
      //           ),
      //         ),
      //         PopupMenuItem(
      //           value: 'delete',
      //           child: Row(
      //             children: [
      //               Icon(Icons.delete, size: 20, color: Colors.red),
      //               SizedBox(width: 8),
      //               Text('Delete', style: TextStyle(color: Colors.red)),
      //             ],
      //           ),
      //         ),
      //       ],
      //     ),
      //   ],
      // ),
//     );
//   }
// }
