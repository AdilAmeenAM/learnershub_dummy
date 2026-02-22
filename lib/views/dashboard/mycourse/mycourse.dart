import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/views/dashboard/mycourse/exams.dart';
import 'package:learnershub/views/dashboard/mycourse/materials.dart';

import '../../../components/utils.dart';
import '../../../viewmodels/mycourse_controller.dart';
import '../dashboard.dart';
import 'lessons.dart';

class MyCourseScreen extends StatelessWidget {
  final CourseController controller = Get.put(CourseController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Mycourse",
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: Get.width / 22, color: textblackColor, fontFamily: font_bold),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            GetStorage().write('home_index', 0);
            Get.offAll(() => dashboard());
            // Get.back();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Image.asset('assets/icons/back.png', width: Get.width / 15),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSelectedCourseSection(),
              SizedBox(height: 30),
              _buildQuickAccessSection(),
              SizedBox(height: 30),
              _buildLiveCard('Chartered Accountant'),
              SizedBox(height: 30),
              _buildSubjectsSection(),
              SizedBox(height: 30),
              _buildUpcomingLiveSection(),

              // SizedBox(height: 30),
              Container(
                // padding: EdgeInsets.symmetric(horizontal: 11),
                child: Image.asset('assets/img/queries.png', fit: BoxFit.cover),
              ),

              SizedBox(height: 10),
              Container(
                // padding: EdgeInsets.symmetric(horizontal: 11),
                child: Image.asset('assets/img/contact_call.png', fit: BoxFit.cover),
              ),
              SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedCourseSection() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(color: Color(0xFFFFF6F0), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selected Course',
                style: TextStyle(color: Colors.grey[600], fontSize: Get.width / 32),
              ),
              SizedBox(height: 4),
              Obx(
                () => Container(
                  // color: Colors.yellow,
                  width: Get.width / 1.9,
                  child: Text(
                    controller.selectedCourse.value,
                    style: TextStyle(fontSize: Get.width / 26, fontWeight: FontWeight.w600, color: Colors.black87),
                  ),
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: controller.changeCourse,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Change',
                  style: TextStyle(fontWeight: FontWeight.w600, fontFamily: font_regular, fontSize: Get.width / 34),
                ),
                SizedBox(width: 4),
                Icon(CupertinoIcons.arrow_right_arrow_left, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessSection() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Get.to(() => exams());
            },
            child: _buildQuickAccessCard(icon: 'assets/icons/exams.png', iconColor: Colors.transparent, title: 'Exam', backgroundColor: Color(0xFFE3F2FD)),
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: () => Get.to(() => materials()),
            child: _buildQuickAccessCard(icon: 'assets/icons/materials.png', iconColor: Colors.transparent, title: 'Materials', backgroundColor: Color(0xFFE3F2FD)),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAccessCard({required String icon, required Color iconColor, required String title, required Color backgroundColor}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      decoration: BoxDecoration(
        // color: backgroundColor,
        gradient: LinearGradient(colors: [backgroundColor, backgroundColor, backgroundColor.withValues(alpha: .5)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            height: Get.height * .07,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            // child: Icon(icon, color: iconColor, size: 24),
            child: Image.asset(icon, width: Get.height / 26),
          ),
          SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w700, fontFamily: font_regular, fontSize: Get.width / 28),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveCard(String title) {
    return GestureDetector(
      // onTap: () => controller.navigateToSubject(title),
      child: Container(
        width: Get.width,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 0),
        decoration: BoxDecoration(
          // color: color,
          image: DecorationImage(image: AssetImage('assets/bg/live_bg.png'), fit: BoxFit.fill),
          // borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Image.asset('assets/icons/live.png', width: Get.width / 5),
            // SizedBox(width: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: Get.width / 1.65,
                  // color: Colors.yellow,
                  child: Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.w600, fontFamily: font_regular, fontSize: Get.width / 28),
                  ),
                ),
                SizedBox(height: 10),
                Image.asset('assets/icons/live_now.png', width: Get.width / 5),
                // Icon(
                //   Icons.arrow_forward,
                //   color: Colors.white,
                //   size: 20,
                // ),
              ],
            ),
            Icon(CupertinoIcons.right_chevron),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectsSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Subjects',
              style: TextStyle(fontWeight: FontWeight.w600, fontFamily: font_bold, fontSize: Get.width / 22),
            ),
            // GestureDetector(
            //   onTap: controller.viewAllSubjects,
            //   child: Text(
            //     'View all',
            //     style: TextStyle(
            //       fontSize: 14,
            //       color: Color(0xFF1565C0),
            //       fontWeight: FontWeight.w500,
            //     ),
            //   ),
            // ),
          ],
        ),
        SizedBox(height: 16),
        Container(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(() => CourseProgressScreen(subject_name: 'Introduction to Financial Accounting'));
                  },
                  child: _buildSubjectCard('Introduction to Financial Accounting', Color(0xFF1A237E), 'on'),
                ),
                SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    // Get.to(()=> CourseProgressScreen(subject_name: 'Accounting for Assets & Liabilities',));
                    getShowMessage('Subject not available for now', 'Warning');
                  },
                  child: _buildSubjectCard('Preparation of Financial Statements', Color(0xFF1A237E), 'off'),
                ),
                SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    // Get.to(()=> CourseProgressScreen(subject_name: 'Accounting for Assets & Liabilities',));
                    getShowMessage('Subject not available for now', 'Warning');
                  },
                  child: _buildSubjectCard('Accounting for Assets & Liabilities', Color(0xFF1A237E), 'off'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectCard(String title, Color color, lock) {
    return GestureDetector(
      // onTap: () => controller.navigateToSubject(title),
      child: Stack(
        children: [
          Container(
            width: 165,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              // color: color,
              image: DecorationImage(image: AssetImage('assets/bg/subject_bg.png'), opacity: lock == 'off' ? 0.4 : 1, fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500, height: 1.3),
                ),
                SizedBox(height: 40),
                // Icon(
                //   Icons.arrow_forward,
                //   color: Colors.white,
                //   size: 20,
                // ),
              ],
            ),
          ),
          if (lock == 'off')
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                // alignment: Alignment.center,
                height: 60,
                decoration: BoxDecoration(
                  // color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.lock, color: textblackColor),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildUpcomingLiveSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upcoming Live',
          style: TextStyle(fontWeight: FontWeight.w700, fontFamily: font_bold, fontSize: Get.width / 22),
        ),
        SizedBox(height: 16),
        Container(
          height: 180,
          child: ListView.builder(
            itemCount: 3,
            physics: ScrollPhysics(),
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Container(child: _buildLiveClassCard('Employment Taxes', 'Wed 27', '180 Min', '10:00 Pm'));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLiveClassCard(String title, String date, String duration, String time) {
    return Container(
      width: Get.width / 2.0,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: Get.width,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
            decoration: BoxDecoration(
              // color: Color(0xFFFF7043),
              image: DecorationImage(image: AssetImage('assets/bg/upcoming_live.png'), fit: BoxFit.fitWidth),
              // borderRadius: BorderRadius.circular(6),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        date,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                      ),
                      Text('$duration  $time', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => controller.joinLiveClass(title),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[400],
                      foregroundColor: Colors.black87,
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Join Now', style: TextStyle(fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
