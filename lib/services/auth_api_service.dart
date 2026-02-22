import 'dart:io';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/services/common_api_service.dart';
import 'package:learnershub/viewmodels/auth_controller.dart';

class AuthApiService {


  static Future login_api() async {
    final data = await CommonApiService.getRequest(baseurl+'login');
      return data;
  }



}