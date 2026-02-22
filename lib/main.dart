import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/views/auth/splash.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // For iOS only
  // addListenerPreventScreenshot();
  // For iOS and Android
  // protectDataLeakageOn();
  await GetStorage.init();
  GetStorage().write('home_index', 0);

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.light, fontFamily: font_regular),
      home: SplashScreen(),
    ),
  );
}
