// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../viewmodels/item_controller.dart';
//
// class AddItemView extends StatelessWidget {
//   final controller = Get.find<ItemController>();
//
//   final nameController = TextEditingController();
//   final descController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add Item')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: InputDecoration(labelText: 'Name'),
//             ),
//             TextField(
//               controller: descController,
//               decoration: InputDecoration(labelText: 'Description'),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 controller.addItem(
//                   nameController.text,
//                   descController.text,
//                 );
//                 Get.back();
//               },
//               child: Text('Add'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }