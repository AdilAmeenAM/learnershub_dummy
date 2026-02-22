import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnershub/views/dashboard/mycourse/video_page.dart';
import 'package:learnershub/views/dashboard/player/player_page.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';

class ExamCardController extends GetxController {
  var examTitle = 'Chartered Accountant'.obs;
  var questionCount = 25.obs;
  var duration = 30.obs; // in minutes
  var examDate = 'Jan 23'.obs;
  var examTime = '02:00 PM'.obs;

  void attemptExam() {
    print('Attempting exam: ${examTitle.value}');
    showInfo('Info', 'Coming Soon');
    // Handle exam attempt logic here
  }
}

class exams extends StatelessWidget {
  // final CourseProgressController controller = Get.put(CourseProgressController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: TabBar(
                // controller: controller.tabController,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelStyle: TextStyle(fontSize: Get.width * .035, fontFamily: font_bold, color: textwhiteColor),
                unselectedLabelStyle: TextStyle(fontSize: Get.width * .035, fontFamily: font_bold, color: textblackColor.withValues(alpha: .4)),
                // labelColor: primaryColor,
                // unselectedLabelColor: textblackColor,
                // indicatorColor: primaryColor,
                indicator: BoxDecoration(borderRadius: BorderRadius.circular(30), color: primaryColor),
                tabs: [
                  Tab(child: Text("Upcoming Exams")),
                  Tab(child: Text("Completed Exams")),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(padding: EdgeInsets.symmetric(horizontal: 16), child: Divider()),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    physics: ScrollPhysics(),
                    padding: EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            showInfo('Info', 'Coming Soon');
                          },
                          child: UpcomingExamCard());
                    },
                  ),
                  ListView.builder(
                    itemCount: 1,
                    shrinkWrap: true,
                    physics: ScrollPhysics(),
                    padding: EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            showInfo('Info', 'Not available for now');
                          },child: ResultExamCard());
                    },
                  ),
                ],
              ),
            ),
            // _buildProgressCard(),
            // Expanded(
            //   child: _buildFoundationModules(),
            // ),
            // _buildFoundationModules(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
          margin: EdgeInsets.only(bottom: Get.height * .04),
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [primaryColor, Color(0xFF0D47A1)]),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      'Chartered Accountant',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // SizedBox(width: 44), // Balance the back button
                ],
              ),
              SizedBox(height: Get.height * .07),
            ],
          ),
        ),
        Positioned(bottom: 0, right: 0, left: 0, child: _buildProgressCard()),
      ],
    );
  }

  Widget _buildProgressCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              width: Get.width,
              child: TextField(
                // onChanged: (text){ controller.filterChat(text);},
                // controller: controller.searchController,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(fontSize: Get.width / 28, color: Colors.black, fontFamily: font_regular),
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent, width: 1),
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent, width: 1),
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                  hintStyle: TextStyle(fontFamily: font_regular, color: Colors.black38, fontSize: Get.width / 28),
                  hintText: "Search",
                  fillColor: textwhiteColor,
                  prefixIcon: Container(
                    padding: const EdgeInsets.all(14),
                    // child: Image.asset('assets/icons/search.png',width: 0,color: Colors.black54,),
                    child: Icon(CupertinoIcons.search, color: Colors.black54),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class UpcomingExamCard extends StatelessWidget {
  final ExamCardController controller = Get.put(ExamCardController());

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: primaryColor, width: 3)),
          borderRadius: BorderRadius.circular(11),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Expanded(
                    child: Text(
                      '${controller.examTitle.value} ',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                _buildCompactDetail('assets/icons/question.png', Color(0xFF29B6F6), controller.questionCount, 'Questions'),
                SizedBox(width: 20),
                _buildCompactDetail('assets/icons/time.png', Color(0xFFFF7043), controller.duration, 'Mins'),
              ],
            ),
            Row(
              children: [
                _buildDateTime(),
                Spacer(),
                ElevatedButton(
                  onPressed: controller.attemptExam,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    elevation: 0,
                  ),
                  child: Text(
                      // 'Attempt Now',
                      'Upcoming',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactDetail(String icon, Color color, RxInt value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          // width: 18,
          // height: 18,
          // decoration: BoxDecoration( shape: BoxShape.circle),
          // child: Icon(icon, color: Colors.white, size: 10),
          child: Image.asset(icon, width: 25),
        ),
        SizedBox(width: 6),
        Obx(
          () => Text(
            '${value.value} $label',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  Widget _buildDateTime() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Icon(Icons.calendar_today_outlined, color: Color(0xFFFF7043), size: 14),
        Image.asset('assets/icons/date.png', width: 25),
        SizedBox(width: 4),
        Obx(
          () => Text(
            '${controller.examDate.value}, ${controller.examTime.value}',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}

class ResultExamCard extends StatelessWidget {
  final ExamCardController controller = Get.put(ExamCardController());

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: primaryColor, width: 3)),
          borderRadius: BorderRadius.circular(11),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Expanded(
                    child: Text(
                      controller.examTitle.value,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(children: [_buildCompactDetail('assets/icons/question.png', Color(0xFF29B6F6), controller.questionCount, 'Questions'), SizedBox(width: 20)]),
            Row(
              children: [
                _buildCompactDetail('assets/icons/time.png', Color(0xFFFF7043), controller.duration, 'Mins'),
                Spacer(),
                ElevatedButton(
                  onPressed: controller.attemptExam,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    elevation: 0,
                  ),
                  child: Row(
                    children: [
                      Text('View Result', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      Icon(Icons.chevron_right_outlined, size: 25),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactDetail(String icon, Color color, RxInt value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          // width: 18,
          // height: 18,
          // decoration: BoxDecoration( shape: BoxShape.circle),
          // child: Icon(icon, color: Colors.white, size: 10),
          child: Image.asset(icon, width: 25),
        ),
        SizedBox(width: 6),
        Obx(
          () => Text(
            '${value.value} $label',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  // Widget _buildCompactDetail(IconData icon, Color color, RxInt value, String label) {
  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       Container(
  //         width: 18,
  //         height: 18,
  //         decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  //         child: Icon(icon, color: Colors.white, size: 10),
  //       ),
  //       SizedBox(width: 6),
  //       Obx(
  //         () => Text(
  //           '${value.value} $label',
  //           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _buildDateTime() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.calendar_today_outlined, color: Color(0xFFFF7043), size: 14),
        SizedBox(width: 4),
        Obx(
          () => Text(
            '${controller.examDate.value}, ${controller.examTime.value}',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
