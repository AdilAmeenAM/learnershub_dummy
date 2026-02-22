import 'package:get/get.dart';
import '../models/demo_model.dart';
import '../services/api_service.dart';

class ItemController extends GetxController {
  var items = <DemoModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchItems();
    super.onInit();
  }

  void fetchItems() async {
    isLoading.value = true;
    try {
      final fetchedItems = await ApiService.fetchItems();
      items.assignAll(fetchedItems);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load items');
    } finally {
      isLoading.value = false;
    }
  }

  void addItem(String name, String description) async {
    final data = await ApiService.addItem(name: '', description: '');
    if (data['status'].toString() == "1") {
      items.add(DemoModel(name: name, description: description));
      Get.back();
    } else {
      Get.snackbar('Error', 'Failed to add item');
    }
  }
}