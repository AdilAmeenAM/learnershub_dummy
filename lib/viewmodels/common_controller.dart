import 'dart:async';
import 'package:learnershub/views/auth/login.dart';
import 'package:learnershub/views/auth/onboarding/onboarding.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/demo_model.dart';
import '../services/api_service.dart';
import '../views/dashboard/dashboard.dart';

class CommonController extends GetxController {

  get_appversion() async {

    startTimer();

    // bool version;
    // try {
    //   var data = await ApiBasehandler.app_version();
    //   print('after call------------------');
    //   update();
    //
    //   appversion = data;
    //
    //   GetStorage()
    //       .write('privacy_policy', appversion['privacy_policy'].toString());
    //
    //   if (Platform.isIOS) {
    //     if (appversion['ios_payment_version'].toString() ==
    //         ios_version.toString()) {
    //       GetStorage().write('pay_version', 'true');
    //     } else {
    //       GetStorage().write('pay_version', 'false');
    //     }
    //   } else {
    //     if (appversion['android_payment_version'].toString() ==
    //         android_version.toString()) {
    //       GetStorage().write('pay_version', 'true');
    //     } else {
    //       GetStorage().write('pay_version', 'false');
    //     }
    //   }
    //
    //   print('iOS-----');
    //   if (GetPlatform.isIOS &&
    //       int.parse(
    //           dot_replace(appversion['ios_force_update'].toString())) >
    //           int.parse(dot_replace(ios_version.toString())) ||
    //       GetPlatform.isAndroid &&
    //           int.parse(dot_replace(
    //               appversion['android_force_update'].toString())) >
    //               int.parse(dot_replace(android_version.toString()))) {
    //     Get.offAll(() => force_update(data: [data]));
    //   } else {
    //     startTimer();
    //   }
    //
    //   is_appversion_loading = false;
    //   update();
    // } catch (e) {
    //   print("Error fetching app version: $e");
    // }
  }

  dot_replace(string) {
    return string.toString().replaceAll('.', '').toString();
  }


  startTimer() async {
    var duration = const Duration(seconds: 2);
    return Timer(duration, () {
      // Get.offAll(() => GetStorage().read('onboarding').toString() == "false" ? login() : onboarding());
      Get.offAll(() =>GetStorage().read('onboarding').toString() == "false" ? GetStorage().read('login_status').toString() == "true" ? dashboard() : login() : onboarding());
    });
  }


}