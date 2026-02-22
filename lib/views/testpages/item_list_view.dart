// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../viewmodels/item_controller.dart';
//
// class ItemListView extends StatelessWidget {
//   final ItemController controller = Get.put(ItemController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Items')),
//       body: Obx(() => ListView.builder(
//         itemCount: controller.items.length,
//         itemBuilder: (context, index) {
//           final item = controller.items[index];
//           return ListTile(
//             title: Text(item.name),
//             subtitle: Text(item.description),
//           );
//         },
//       )),
//       floatingActionButton: FloatingActionButton(
//         onPressed: (){
//           // Get.toNamed(AppRoutes.ADD_ITEM);
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }