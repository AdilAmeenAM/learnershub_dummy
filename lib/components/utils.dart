import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnershub/views/auth/login.dart';
import 'package:screen_protector/screen_protector.dart';
import 'package:url_launcher/url_launcher.dart';



launchURL(urll) async {
  final Uri uri = Uri.parse(urll.toString());
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    getShowMessage('Error','Cannot open the link: $urll');
  }
}


void getShowMessage(String message, String type) {
  Color backgroundColor = Colors.green;
  IconData icon = Icons.check_circle;
  String title = "Success";

  switch (type) {
    case "Error":
      title = "Heads Up";
      backgroundColor = Colors.red.withOpacity(0.8);
      icon = Icons.error;
      break;
    case "Success":
      title = "Heads Up";
      backgroundColor = Colors.green;
      icon = Icons.check_circle;
      break;
    case "Warning":
      title = "Heads Up";
      backgroundColor = Colors.orange;
      icon = Icons.warning;
      break;
    case "Info":
      title = "Heads Up";
      backgroundColor = Colors.blue;
      icon = Icons.info;
  }

  // Show the Snackbar

  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    icon: Icon(icon),
    colorText: Colors.white,
  );
}

showError(title, content) {
  Get.snackbar(title, content,
      backgroundColor: Colors.red, colorText: Colors.white);
}

showSuccess(title, content) {
  Get.snackbar(title, content,
      backgroundColor: Colors.green, colorText: Colors.white);
}

showWarning(title, content) {
  Get.snackbar(title, content,
      backgroundColor: Colors.amber, colorText: Colors.white);
}

showInfo(title, content) {
  Get.snackbar(title, content,
      backgroundColor: Colors.blue, colorText: Colors.white);
}


// ------------------screen rec---------------------------------------------

void preventScreenshotOn() async {
  await ScreenProtector.preventScreenshotOn();
}

void preventScreenshotOff() async {
  await ScreenProtector.preventScreenshotOff();
}

void addListenerPreventScreenshot() async {
  ScreenProtector.addListener(() {
    // Screenshot
    // debugPrint('Screenshot:');
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Screenshot!'),
    // ));

    // Get.to(() => screen_rec_prev());
  }, (isCaptured) {
    // Screen Record
    debugPrint('Screen Record:');
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Screen Record----!'),
    // ));
    Get.offAll(() => login());
  });
}

void removeListenerPreventScreenshot() async {
  ScreenProtector.removeListener();
}

void protectDataLeakageOn() async {
  if (Platform.isIOS) {
    await ScreenProtector.protectDataLeakageWithColor(Colors.white);
  } else if (Platform.isAndroid) {
    await ScreenProtector.protectDataLeakageOn();
  }
}
// ------------------screen rec---------------------------------------------