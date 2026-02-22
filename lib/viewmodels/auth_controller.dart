import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:learnershub/services/auth_api_service.dart';
import '../models/demo_model.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {

  var isAuthLoading = false.obs;
  var countryFlag = "🇮🇳".obs;
  var countrycode_number = "91".obs,countrycode_text = "IN".obs;
  TextEditingController login_phoneclr = TextEditingController();
  TextEditingController register_phoneclr = TextEditingController();
  TextEditingController nameclr = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  void login() async {
    isAuthLoading.value = true;
    try {
      final fetchedItems = await AuthApiService.login_api();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load items');
    } finally {
      isAuthLoading.value = false;
    }
  }

}