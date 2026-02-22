import 'package:get/get.dart';

class CourseController extends GetxController {
  var selectedCourse = 'CA Final'.obs;

  void changeCourse() {
    // Handle course change logic here
    print('Change course tapped');
  }

  void viewAllSubjects() {
    // Handle view all subjects
    print('View all subjects tapped');
  }

  void navigateToSubject(String subject) {
    // Handle subject navigation
    print('Navigate to: $subject');
  }

  void joinLiveClass(String className) {
    // Handle join live class
    print('Join: $className');
  }
}
