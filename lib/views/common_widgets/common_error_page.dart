import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';

class CommonErrorPage extends StatelessWidget {
  final dynamic response; // Your API response object

  const CommonErrorPage({
    Key? key,
    required this.response,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final errorData = _parseErrorData();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Get.back(),
          color: Colors.grey[700],
        ),
        title: Text(
          'Error',
          style: TextStyle(
            color: Colors.grey[800],
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Error Icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: errorData['color'].withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        errorData['icon'],
                        size: 60,
                        color: errorData['color'],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Status Code Badge
                    if (errorData['statusCode'] != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: errorData['color'].withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: errorData['color'].withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          'Error ${errorData['statusCode']}',
                          style: TextStyle(
                            color: errorData['color'],
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),

                    if (errorData['statusCode'] != null)
                      const SizedBox(height: 24),

                    // Error Title
                    Text(
                      errorData['title'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    // Error Message
                    Text(
                      errorData['message'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    // Error Details
                    if (errorData['details'] != null) ...[
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Details:',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              errorData['details'],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Action Buttons
              Column(
                children: [
                  // Try Again Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: errorData['color'],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.refresh_rounded),
                          SizedBox(width: 8),
                          Text(
                            'Try Again',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Go Home Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Get.offAllNamed('/'), // Adjust route as needed
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey[700],
                        side: BorderSide(color: Colors.grey[300]!),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.home_outlined),
                          SizedBox(width: 8),
                          Text(
                            'Go Home',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> _parseErrorData() {
    int? statusCode;
    String title = 'Something went wrong';
    String message = 'An unexpected error occurred. Please try again.';
    String? details;

    try {
      // Try to get status code from response
      statusCode = response.statusCode;

      // Try to decode response body
      Map<String, dynamic>? decodedBody;
      if (response.body != null && response.body.isNotEmpty) {
        try {
          decodedBody = json.decode(response.body);
        } catch (e) {
          // If JSON decode fails, use raw body as details
          details = response.body.toString();
        }
      }

      // Extract data from decoded body if available
      if (decodedBody != null) {
        // Get title from various possible fields
        title = decodedBody['title'] ??
            decodedBody['error'] ??
            decodedBody['type'] ??
            _getTitleFromStatusCode(statusCode);

        // Get message from various possible fields
        message = decodedBody['message'] ??
            decodedBody['error_description'] ??
            decodedBody['detail'] ??
            decodedBody['description'] ??
            _getMessageFromStatusCode(statusCode);

        // Get details from various possible fields
        details = decodedBody['details']?.toString() ??
            decodedBody['error_details']?.toString() ??
            decodedBody['debug_info']?.toString() ??
            decodedBody['trace']?.toString() ??
            details;
      } else {
        // Use defaults based on status code
        title = _getTitleFromStatusCode(statusCode);
        message = _getMessageFromStatusCode(statusCode);
      }
    } catch (e) {
      // Fallback error handling
      details = 'Unable to parse error response: ${e.toString()}';
    }

    // Get UI elements based on status code
    final uiElements = _getUIElements(statusCode);

    return {
      'statusCode': statusCode,
      'title': title,
      'message': message,
      'details': details,
      'icon': uiElements['icon'],
      'color': uiElements['color'],
    };
  }

  String _getTitleFromStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad Request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Access Forbidden';
      case 404:
        return 'Not Found';
      case 408:
        return 'Request Timeout';
      case 422:
        return 'Validation Error';
      case 429:
        return 'Too Many Requests';
      case 500:
        return 'Server Error';
      case 502:
        return 'Bad Gateway';
      case 503:
        return 'Service Unavailable';
      case 504:
        return 'Gateway Timeout';
      default:
        return 'Something went wrong';
    }
  }

  String _getMessageFromStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'The request was invalid. Please check your input and try again.';
      case 401:
        return 'You need to log in to access this resource.';
      case 403:
        return 'You don\'t have permission to access this resource.';
      case 404:
        return 'The requested resource could not be found.';
      case 408:
        return 'The request took too long to complete. Please try again.';
      case 422:
        return 'The data you submitted contains validation errors.';
      case 429:
        return 'You\'ve made too many requests. Please wait and try again.';
      case 500:
        return 'Something went wrong on our end. Please try again later.';
      case 502:
        return 'There\'s a problem with the server. Please try again later.';
      case 503:
        return 'The service is temporarily unavailable. Please try again later.';
      case 504:
        return 'The server took too long to respond. Please try again.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }

  Map<String, dynamic> _getUIElements(int? statusCode) {
    switch (statusCode) {
      case 400:
      case 422:
        return {
          'icon': Icons.warning_amber_rounded,
          'color': Colors.orange,
        };
      case 401:
        return {
          'icon': Icons.lock_outline_rounded,
          'color': Colors.amber,
        };
      case 403:
        return {
          'icon': Icons.block_rounded,
          'color': Colors.deepOrange,
        };
      case 404:
        return {
          'icon': Icons.search_off_rounded,
          'color': Colors.blue,
        };
      case 408:
      case 504:
        return {
          'icon': Icons.timer_off_rounded,
          'color': Colors.purple,
        };
      case 429:
        return {
          'icon': Icons.speed_rounded,
          'color': Colors.indigo,
        };
      case 500:
      case 502:
      case 503:
      default:
        return {
          'icon': Icons.error_outline_rounded,
          'color': Colors.red,
        };
    }
  }
}

// Usage Example (How you'll use it):
/*
// In your API call
if (response.statusCode != 200 && response.statusCode != 201) {
  Get.to(CommonErrorPage(response: response));
}
*/