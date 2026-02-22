import 'dart:convert';
import 'dart:io';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/views/common_widgets/common_error_page.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/demo_model.dart';

class CommonApiService {


  // common GET method ---------------------------------------------

  static Future<dynamic> getRequest(String url) async {
    final response = await http.get(Uri.parse(url));
    final String decodedBody = utf8.decode(response.bodyBytes);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(decodedBody); // Can be List or Map
    } else {
      // Navigate to Common Error page
      Get.to(CommonErrorPage(response: response,));
      throw Exception('GET request failed: $decodedBody');
    }
  }

  // common POST method ---------------------------------------------


  static Future<Map<String, dynamic>> postMultipartRequest({
    required String url,
    required Map<String, String> fields,
    Map<String, File>? files, // optional multiple files
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    request.fields.addAll(fields);

    if (files != null) {
      for (var entry in files.entries) {
        request.files.add(await http.MultipartFile.fromPath(entry.key, entry.value.path));
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    final String decodedBody = utf8.decode(response.bodyBytes);
    final Map<String, dynamic> responseData = jsonDecode(decodedBody);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return responseData;
    } else {
      Get.to(CommonErrorPage(response: response));
      throw Exception('POST request failed: $decodedBody');
    }
  }



}