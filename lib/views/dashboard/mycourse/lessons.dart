import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnershub/components/utils.dart';
import 'package:learnershub/views/dashboard/mycourse/video_page.dart';
import 'package:learnershub/views/dashboard/player/player_page.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

import '../../../components/constants.dart';

class CourseProgressController extends GetxController {
  var completedCount = 1.obs;
  var totalCount = 4.obs;

  // var courseName = 'Introduction to Financial Accounting'.obs;

  // Sample foundation modules data
  var foundationModules = <FoundationModule>[
    FoundationModule(id: 1, title: 'Foundation', isCompleted: true),
    FoundationModule(id: 2, title: 'Foundation', isCompleted: false),
    FoundationModule(id: 3, title: 'Foundation', isCompleted: false),
    FoundationModule(id: 4, title: 'Foundation', isCompleted: false),
    FoundationModule(id: 3, title: 'Foundation', isCompleted: false),
    FoundationModule(id: 4, title: 'Foundation', isCompleted: false),
  ].obs;

  double get completionPercentage => (completedCount.value / totalCount.value * 100).round().toDouble();

  void navigateBack() {
    Get.back();
  }

  void openFoundationModule(int moduleId) {
    print('Open foundation module: $moduleId');
    // Handle module navigation
  }

  List lessondata = [
    {"id": "1", "title": "Accounting Basics", "image": "assets/temp/demo_video1.png", "video_url": "https://trogon.info/demo/demovideos/learnershub/accounting_basics.mp4", "free": "on"},
    {"id": "2", "title": "Partnership Accounts", "image": "assets/temp/demo_video2.png", "video_url": "https://trogon.info/demo/demovideos/learnershub/partnership_accounts.mp4","free": "on"},
    {"id": "3", "title": "Direct Tax", "image": "assets/temp/demo_video3.png", "video_url": "https://trogon.info/demo/demovideos/learnershub/direct_tax.mp4","free": "off"},
    {"id": "4", "title": "Financial Accounting", "image": "assets/temp/demo_video4.png", "video_url": "https://trogon.info/demo/demovideos/learnershub/financial_accounting.mp4","free": "off"},
  ];
}

class FoundationModule {
  final int id;
  final String title;
  final bool isCompleted;

  FoundationModule({required this.id, required this.title, required this.isCompleted});
}

class CourseProgressScreen extends StatelessWidget {
  final CourseProgressController controller = Get.put(CourseProgressController());

  String subject_name;

  CourseProgressScreen({super.key, required this.subject_name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            // _buildProgressCard(),
            // Expanded(
            //   child: _buildFoundationModules(),
            // ),
            _buildFoundationModules(),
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
          margin: EdgeInsets.only(bottom: Get.height / 9.9),
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [primaryColor, Color(0xFF0D47A1)]),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: controller.navigateBack,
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
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          _buildCircularProgress(),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    '${controller.completedCount.value} of ${controller.totalCount.value} Completed',
                    style: TextStyle(color: Colors.grey[600], fontSize: Get.width / 30),
                  ),
                ),
                SizedBox(height: 4),
                // Obx(
                //   () => Text(
                //     controller.courseName.value,
                //     style: TextStyle(fontSize: Get.width / 23, fontWeight: FontWeight.w600, color: Colors.black87),
                //   ),
                // ),
                Text(
                  subject_name.toString(),
                  style: TextStyle(fontSize: Get.width / 23, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildCircularProgress() {
  //   return Obx(() => SizedBox(
  //     width: 80,
  //     height: 80,
  //     child: Stack(
  //       children: [
  //         Container(
  //           width: 50,
  //           height: 50,
  //           child: CircularProgressIndicator(
  //             value: controller.completionPercentage / 100,
  //             strokeWidth: 5,
  //             backgroundColor: Colors.grey[200],
  //             valueColor: AlwaysStoppedAnimation<Color>(
  //               Color(0xFF1565C0),
  //             ),
  //           ),
  //         ),
  //         Center(
  //           child: Text(
  //             '${controller.completionPercentage.toInt()}%',
  //             style: TextStyle(
  //               fontSize: 16,
  //               fontWeight: FontWeight.bold,
  //               color: Color(0xFF1565C0),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   ));
  // }

  Widget _buildCircularProgress() {
    return SizedBox(
      // width: 80,
      // height: 80,
      child: Container(
        alignment: Alignment.center,
        // padding: EdgeInsets.symmetric(vertical: 6),
        child: CircularStepProgressIndicator(
          totalSteps: 100,
          // currentStep:controller.mycoursedata[0]["course"]["course_progress"]!=""&&controller.mycoursedata[0]["course"]["course_progress"]!=null? int.parse(controller.mycoursedata[0]["course"]["course_progress"].toString()):0,
          currentStep: 25,
          stepSize: 8,
          selectedColor: primaryColor,
          unselectedColor: Color(0xFFEDEDED),
          padding: 0,
          width: 55,
          height: 55,
          selectedStepSize: 5,
          unselectedStepSize: 5,
          roundedCap: (_, __) => true,
          child: Padding(
            padding: const EdgeInsets.only(top: 12.0, left: 7),
            child: Text(
              // "${controller.mycoursedata[0]["course"]["course_progress"].toString()}%",
              "25%",
              style: TextStyle(color: textblackColor, fontWeight: FontWeight.w600, fontSize: Get.width / 34, fontFamily: font_bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoundationModules() {
    return GetBuilder<CourseProgressController>(
      builder: (controller) {
        return Container(
          padding: EdgeInsets.only(right: 20),
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(0),
            shrinkWrap: true,
            // itemCount: 1,
            itemCount: controller.lessondata.length,
            itemBuilder: (BuildContext context, int index) {
              Map data = controller.lessondata[index];

              return Container(
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Container(
                        // color: Colors.yellow,
                        width: Get.width / 7,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                // color: index == 0 ? Colors.transparent : Colors.green.withOpacity(0.6),width: 0.5,
                                child: index == 0 ? SizedBox() : Image.asset("assets/bg/dotted_line.png", height: 10, color: primaryColor),
                              ),
                            ),
                            Container(
                              // padding: EdgeInsets.symmetric(vertical: 5),
                              decoration: BoxDecoration(
                                color: index == 0 ? primaryColor : textblackColor.withValues(alpha: .1),
                                borderRadius: BorderRadius.circular(1000),
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: Colors.black.withOpacity(0.2), // Shadow color with opacity
                                //     spreadRadius: 1, // Controls how much the shadow spreads
                                //     blurRadius: 5, // Softness of the shadow
                                //     offset: Offset(0, 3), // Moves shadow downwards (x: 0, y: positive for bottom)
                                //   ),
                                // ],
                                // border: Border.all(color: Colors.green.withOpacity(0.2), width: 2),
                              ),
                              width: Get.width / 15,
                              height: Get.width / 15,
                              alignment: Alignment.center,
                              child: index == 0 ? Icon(Icons.done_outlined, color: textwhiteColor, size: 18) : Container(),
                              // child: Text((index+1).toString(),style: TextStyle(color: textblackColor,fontWeight: FontWeight.w600,fontSize: Get.width/21),),
                            ),
                            Expanded(
                              child: Container(
                                // color: index == 5 ? Colors.transparent : Colors.green.withOpacity(0.6),width: 01,
                                child: index == 5 ? SizedBox() : Image.asset("assets/bg/dotted_line.png", height: 10, color: primaryColor),
                              ),
                              // child: Container(color: index == controller.lessondata[0]['lesson'].length-1 ? Colors.transparent : primaryColor.withOpacity(0.6),width: 0.5,),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (data['free'] == 'on') {
                              Get.to(video_page(video_url: data['video_url'].toString()));
                            }
                            else {
                              getShowMessage('Lesson not available for now','Warning');
                            }
                          },
                          child: Container(
                            // padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                            // margin: const EdgeInsets.only(bottom: 20),
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: textblackColor.withOpacity(0.07)),
                              color: textwhiteColor,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1), // Shadow color
                                  spreadRadius: 1, // How much the shadow spreads
                                  blurRadius: 10, // Softness of the shadow
                                  offset: Offset(0, 5), // Moves shadow only downward
                                ),
                              ],
                            ),
                            child: Container(
                              // height: Get.height/9,
                              decoration: BoxDecoration(
                                border: Border(left: BorderSide(color: primaryColor, width: 2)),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: secondaryColor2, width: 1.5),
                                    ),
                                    padding: EdgeInsets.all(16),
                                    child: Text(
                                      '${index + 1}',
                                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.w600, fontSize: Get.width / 25),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                                      // color: Colors.yellow,
                                      child: Text(
                                        // "Basics of accountancy",
                                        data['title'].toString(),
                                        style: TextStyle(color: textblackColor, fontWeight: FontWeight.w600, fontSize: Get.width / 25),
                                        maxLines: 2,
                                      ),
                                    ),
                                  ),
                                  // Spacer(),
                                  Icon(data['free'] == 'on' ? CupertinoIcons.right_chevron : Icons.lock, color: primaryColor),
                                  // Icon(CupertinoIcons.right_chevron),
                                ],
                              ),
                              // child: Text(data['title'].toString(),style: TextStyle(color: textblackColor,fontWeight: FontWeight.w600,fontSize: Get.width/25),maxLines: 2,),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  // Widget _buildFoundationModules() {
  //   return Container(
  //     padding: EdgeInsets.symmetric(horizontal: 20),
  //     child: Obx(() => ListView.separated(
  //       itemCount: controller.foundationModules.length,
  //       separatorBuilder: (context, index) => SizedBox(height: 0),
  //       itemBuilder: (context, index) {
  //         final module = controller.foundationModules[index];
  //         final isFirst = index == 0;
  //         final isLast = index == controller.foundationModules.length - 1;
  //
  //         return _buildModuleItem(
  //           module: module,
  //           isFirst: isFirst,
  //           isLast: isLast,
  //         );
  //       },
  //     )),
  //   );
  // }

  Widget _buildModuleItem({required FoundationModule module, required bool isFirst, required bool isLast}) {
    return GestureDetector(
      onTap: () => controller.openFoundationModule(module.id),
      child: Container(
        child: Row(
          children: [
            _buildTimelineIndicator(isCompleted: module.isCompleted, isFirst: isFirst, isLast: isLast),
            SizedBox(width: 16),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    _buildModuleNumber(module.id, module.isCompleted),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        module.title,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black87),
                      ),
                    ),
                    Icon(Icons.chevron_right, color: Colors.grey[400], size: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineIndicator({required bool isCompleted, required bool isFirst, required bool isLast}) {
    return Container(
      width: 24,
      child: Column(
        children: [
          if (!isFirst) Container(width: 2, height: 20, color: Colors.grey[300]),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(shape: BoxShape.circle, color: isCompleted ? Color(0xFF1565C0) : Colors.grey[300]),
            child: isCompleted ? Icon(Icons.check, color: Colors.white, size: 16) : Container(),
          ),
          if (!isLast) Container(width: 2, height: 40, color: Colors.grey[300]),
        ],
      ),
    );
  }

  Widget _buildModuleNumber(int number, bool isCompleted) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: isCompleted ? Color(0xFF1565C0) : Colors.grey[300]!, width: 2),
        color: Colors.white,
      ),
      child: Center(
        child: Text(
          number.toString(),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: isCompleted ? Color(0xFF1565C0) : Colors.grey[600]),
        ),
      ),
    );
  }
}
