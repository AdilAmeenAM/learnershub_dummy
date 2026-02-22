import 'dart:io';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/services/common_api_service.dart';
import '../models/demo_model.dart';

class ApiService {






  //---------------------------- eg api call usage --------------------------------------

  // GET method escample

  static Future<List<DemoModel>> fetchItems() async {
    final data = await CommonApiService.getRequest(baseurl+'items');
      return data.map((e) => DemoModel.fromJson(e)).toList();
  }


  // POST method escample

  static Future<Map<String, dynamic>> addItem({
    required String name,
    required String description,
    File? file,
  }) async {
    return await CommonApiService.postMultipartRequest(
      url: baseurl+'items',
      fields: {
        'name': name,
        'description': description,
      },
      files: file != null ? {'file': file} : null,
    );
  }



}