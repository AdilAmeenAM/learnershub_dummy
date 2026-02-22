import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/views/dashboard/player/player_page.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../components/constants.dart';
import '../../../../components/utils.dart';
import '../../../viewmodels/homecontroller.dart';
import '../../../viewmodels/mycourse_controller.dart';
import '../dashboard.dart';
import '../payment/package.dart';
import 'demo_videos_all.dart';

class course_details extends StatefulWidget {
  String course_id;
  Map data;

  course_details({required this.course_id, required this.data});

  @override
  State<course_details> createState() => _course_detailsState();
}

class _course_detailsState extends State<course_details> {
  Homecontroller controller = Get.put(Homecontroller());

  @override
  void initState() {
    super.initState();
    // controller.getCourseDetails(widget.course_id);
  }

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    int previewLength = 150;
    return GetBuilder<Homecontroller>(
      builder: (controller) {
        return SafeArea(
          top: false,
          child: Scaffold(
            backgroundColor: textwhiteColor,
            body:
                // controller.iscoursedetailsLoad
                //     ? loader()
                //     :
                SafeArea(
                  top: false,
                  child: Container(
                    width: Get.width,
                    height: Get.height,
                    color: textwhiteColor,
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // AppBar(
                                //   toolbarHeight: 0,
                                //   backgroundColor: appbarwhiteColor,
                                //   surfaceTintColor: appbarwhiteColor,
                                // ),
                                AppBar(
                                  backgroundColor: const Color(0xff00ffffff),
                                  surfaceTintColor: const Color(0xff00ffffff),
                                  automaticallyImplyLeading: true,
                                  title: Text(
                                    'Course Details',
                                    style: TextStyle(fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis, fontSize: Get.width / 22, color: textblackColor),
                                    maxLines: 2,
                                    textAlign: TextAlign.start,
                                  ),
                                  centerTitle: true,
                                  leading: GestureDetector(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Image.asset('assets/icons/back.png', width: Get.width / 15),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => player_page(data: {}, video_url: 'https://trogon.info/demo/demovideos/learnershub/accounting_basics.mp4'));
                                  },
                                  child: Stack(
                                    children: [
                                      Container(
                                        height: Get.height * .24,
                                        width: Get.width,
                                        padding: EdgeInsets.symmetric(horizontal: 15),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(25),
                                          child: Container(
                                            // color: Colors.black,
                                            child: Image.asset('assets/temp/course_details.png', fit: BoxFit.cover),
                                            // child: Image.network(detailsdata[0]['course']['course']['thumbnail'].toString(),fit: BoxFit.cover,)
                                            // CachedNetworkImage(
                                            //   imageUrl: detailsdata[0]['course']['thumbnail'].toString(),fit: BoxFit.cover,
                                            //   errorWidget: (a,b,c){
                                            //     return Image.asset('assets/images/placeholder_banner.webp',fit: BoxFit.cover,);
                                            //   },
                                            // )
                                          ),
                                        ),
                                      ),

                                      Positioned(
                                        top: 0,
                                        bottom: 0,
                                        left: 0,
                                        right: 0,
                                        child: Container(
                                          height: Get.height * .24,
                                          margin: EdgeInsets.symmetric(horizontal: 15),
                                          // margin: EdgeInsets.only(right: 12),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(25),
                                            color: Colors.black.withValues(alpha: 0.2),
                                            // gradient: LinearGradient(
                                            //   colors: [Colors.black.withValues(alpha: .7), Colors.black.withValues(alpha: 0.3), Colors.transparent],
                                            //   begin: AlignmentDirectional.bottomCenter,
                                            //   end: AlignmentDirectional.topCenter,
                                            //   stops: [0, 0.5, 1],
                                            // ),
                                          ),
                                        ),
                                      ),
                                      Positioned(top: 0, bottom: 0, left: 0, right: 0, child: Icon(Icons.play_circle_fill_rounded, color: textwhiteColor, size: 35)),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 15),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        // "Chartered Accountant",
                                        // controller.coursedetails[0]["course"]["title"].toString(),
                                        widget.data["title"].toString(),
                                        style: TextStyle(fontSize: Get.width / 20, fontWeight: FontWeight.bold, color: textblackColor, fontFamily: font_bold),
                                      ),
                                      SizedBox(height: 15),

                                      Text(
                                        // "Chartered Accountant",
                                        // controller.coursedetails[0]["course"]["title"].toString(),
                                        widget.data["category"].toString(),
                                        style: TextStyle(
                                          fontSize: Get.width / 28,
                                          // fontWeight: FontWeight.bold,
                                          color: textblackColor,
                                          fontFamily: font_bold,
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Container(
                                        // width: Get.width,
                                        // margin: EdgeInsets.symmetric(horizontal: 8,vertical: 0),
                                        // padding: EdgeInsets.symmetric(horizontal: 8,vertical: 0),
                                        // padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          // color: Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            // Image.asset('assets/img/placeholder_square.png',
                                            // height: Get.height*.03,),
                                            //   Image.network(
                                            Container(
                                              decoration: BoxDecoration(
                                                color: iconBgColor3,
                                                // boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              padding: EdgeInsets.all(10),
                                              child: Icon(CupertinoIcons.book_fill, color: primaryColor),
                                            ),
                                            // SizedBox(width: 8),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 12),
                                              child: Text(
                                                '9 Lessons',
                                                // textAlign: TextAlign.center,
                                                style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                            SizedBox(width: 20),
                                            Container(
                                              decoration: BoxDecoration(
                                                color: iconBgColor3,
                                                // boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              padding: EdgeInsets.all(10),
                                              child: Icon(Icons.timelapse, color: primaryColor),
                                            ),
                                            // SizedBox(width: 8),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 12),
                                              child: Text(
                                                '2h 4min',
                                                // textAlign: TextAlign.center,
                                                style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  decoration: BoxDecoration(color: containerBgColor2),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 15),
                                        child: Container(
                                          child: Text(
                                            "About this class",
                                            style: TextStyle(fontWeight: FontWeight.w700, fontSize: Get.width / 24, fontFamily: font_bold),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 5),
                                            // Description Text
                                            // Text("Forex Trading Education equips learners with the knowledge and skills to navigate the dynamic world of foreign exchange markets. From understanding currency pairs and market analysis to mastering advanced ",style: TextStyle(fontSize: 12),),
                                            Html(
                                              data: isExpanded
                                                  ? controller.coursedetails[0]['course']['description'] // Full description when expanded
                                                  : controller.coursedetails[0]['course']['description'].length > previewLength
                                                  ? controller.coursedetails[0]['course']['description'].substring(0, previewLength) + "..."
                                                  : controller.coursedetails[0]['course']['description'], // Show limited content
                                              shrinkWrap: true,
                                            ),

                                            // "View More" Button (Only if content is long)
                                            if (controller.coursedetails[0]['course']['description'].length > previewLength)
                                              Align(
                                                alignment: Alignment.centerLeft,
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      isExpanded = !isExpanded;
                                                      (context as Element).markNeedsBuild(); // Rebuild widget
                                                    },
                                                    child: Text(
                                                      isExpanded ? "View Less" : "View More",
                                                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 12),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            //
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),

                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        child: Text(
                                          "Course Highlights:",
                                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: Get.width / 24),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  width: Get.width,
                                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  // padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      // Image.asset('assets/img/placeholder_square.png',
                                      // height: Get.height*.03,),
                                      //   Image.network(
                                      Container(
                                        decoration: BoxDecoration(
                                          color: textwhiteColor,
                                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          'assets/icons/live_class.png',
                                          // color: Colors.yellow,
                                          // height: Get.height*.038,
                                          width: Get.height * .04,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            'Live Interactive Classes by PSC Experts',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  width: Get.width,
                                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  // padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      // Image.asset('assets/img/placeholder_square.png',
                                      // height: Get.height*.03,),
                                      //   Image.network(
                                      Container(
                                        decoration: BoxDecoration(
                                          color: textwhiteColor,
                                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          'assets/icons/pdf.png',
                                          // color: Colors.yellow,
                                          // height: Get.height*.038,
                                          width: Get.height * .04,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            'Downloadable Study Materials (PDFs & Notes)',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  width: Get.width,
                                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  // padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      // Image.asset('assets/img/placeholder_square.png',
                                      // height: Get.height*.03,),
                                      //   Image.network(
                                      Container(
                                        decoration: BoxDecoration(
                                          color: textwhiteColor,
                                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          'assets/icons/test.png',
                                          // color: Colors.yellow,
                                          // height: Get.height*.038,
                                          width: Get.height * .04,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            'Mock Tests with Real-Time Analysis',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  width: Get.width,
                                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  // padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      // Image.asset('assets/img/placeholder_square.png',
                                      // height: Get.height*.03,),
                                      //   Image.network(
                                      Container(
                                        decoration: BoxDecoration(
                                          color: textwhiteColor,
                                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          'assets/icons/exam.png',
                                          // color: Colors.yellow,
                                          // height: Get.height*.038,
                                          width: Get.height * .04,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            'Exam-Focused Weekly Practice Tests',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 20),

                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        child: Text(
                                          "What you will learn",
                                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: Get.width / 24),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                ListView.builder(
                                  padding: EdgeInsets.all(0),
                                  itemCount: controller.coursedetails[0]['course']['what_you_learn'].length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var data = controller.coursedetails[0]['course']['what_you_learn'][index];
                                    return Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFD8E9FF),
                                            textwhiteColor,
                                            // textwhiteColor,
                                            // textwhiteColor,
                                            // textwhiteColor,
                                          ],
                                          stops: [0, 0.2],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomCenter,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: Offset(0, -2))],
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                                      margin: EdgeInsets.only(left: 18, right: 18, bottom: 10),
                                      // margin: EdgeInsets.symmetric(vertical: 0,horizontal: 18),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 6),
                                              child: Text(
                                                data['title'].toString(),
                                                // textAlign: TextAlign.center,
                                                style: TextStyle(fontSize: Get.width * .035, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(data['free'] == 'on' ? CupertinoIcons.right_chevron : Icons.lock),
                                          // SizedBox(width: 5),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Demo Videos",
                                        style: TextStyle(fontWeight: FontWeight.w700, fontFamily: font_bold, fontSize: Get.width / 22),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Get.to(()=> view_all_demo_videos());
                                        },
                                        child: Container(
                                          color: Colors.transparent,
                                          padding: EdgeInsets.all(3),
                                          child: Text(
                                            "View all",
                                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: Get.width / 27, color: primaryColor),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  alignment: Alignment.centerLeft,
                                  height: 120,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    physics: ScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: controller.homedata[0]['demo_videos'].length > 4 ? 4 : controller.homedata[0]['demo_videos'].length,
                                    // itemCount: 3,
                                    padding: EdgeInsets.all(0),
                                    itemBuilder: (BuildContext context, int index) {
                                      var data = controller.homedata[0]['demo_videos'][index];
                                      return GestureDetector(
                                        onTap: () {
                                          Get.to(() => player_page(data: {}, video_url: data['video_url'].toString()));
                                        },
                                        child: Stack(
                                          children: [
                                            Container(
                                              width: Get.width / 2.0,
                                              // height: Get.width / 4,
                                              // color: Colors.yellow,
                                              margin: EdgeInsets.only(right: 12),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(10),
                                                // child: CachedNetworkImage(imageUrl: data['cover_image'].toString(), fit: BoxFit.fitWidth, errorWidget: (context, url, error) => Image.asset("assets/images/placeholder_square.png", fit: BoxFit.cover)),
                                                child: Image.asset(data['image'].toString(), fit: BoxFit.fitWidth),
                                                // child: Image.asset(index == 0?'assets/temp/demo_video1.png':index == 1?'assets/temp/demo_video2.png':'assets/temp/demo_video3.png', fit: BoxFit.fitWidth),
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              bottom: 0,
                                              left: 0,
                                              right: 0,
                                              child: Container(
                                                height: 120,
                                                margin: EdgeInsets.only(right: 12),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(20),
                                                  color: Colors.black.withValues(alpha: 0.1),
                                                  // gradient: LinearGradient(
                                                  //   colors: [Colors.black.withValues(alpha: .7), Colors.black.withValues(alpha: 0.3), Colors.transparent],
                                                  //   begin: AlignmentDirectional.bottomCenter,
                                                  //   end: AlignmentDirectional.topCenter,
                                                  //   stops: [0, 0.5, 1],
                                                  // ),
                                                ),
                                              ),
                                            ),
                                            Positioned(top: 0, bottom: 0, left: 0, right: 0, child: Icon(Icons.play_circle_fill_rounded, color: textwhiteColor)),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 20),
                                if (controller.coursedetails[0]['testimonials'].isNotEmpty
                                // && GetStorage().read('pay_version').toString() == "false"
                                )
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 180,
                                        child: ListView.builder(
                                          physics: ScrollPhysics(),
                                          scrollDirection: Axis.horizontal,
                                          padding: EdgeInsets.all(0),
                                          shrinkWrap: true,
                                          itemCount: controller.coursedetails[0]['testimonials'].length,
                                          itemBuilder: (BuildContext context, int index) {
                                            Map data = controller.coursedetails[0]['testimonials'][index];
                                            bool isLongReview = data['testimonial'].toString().length > 50;
                                            return GestureDetector(
                                              onTap: () {
                                                // if (isLongReview) {
                                                //   Get.dialog(
                                                //     AlertDialog(
                                                //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                                //       content: Column(
                                                //         mainAxisSize: MainAxisSize.min,
                                                //         children: [
                                                //           ClipRRect(
                                                //             borderRadius: BorderRadius.circular(30),
                                                //             child:
                                                //             // Image.network(
                                                //             //   data['photo'].toString(),
                                                //             Image.network(
                                                //               data['image'].toString(),
                                                //               width: Get.width / 5,
                                                //               height: Get.width / 5,
                                                //               fit: BoxFit.cover,
                                                //               errorBuilder: (a, b, c) {
                                                //                 return Image.asset('assets/images/placeholder_square.webp', width: Get.width / 5,
                                                //                     fit: BoxFit.fill, height: Get.width / 5);
                                                //               },
                                                //             ),
                                                //           ),
                                                //           SizedBox(height: 10),
                                                //           Text(data['name'].toString(), style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 25)),
                                                //           // SizedBox(height: 5),
                                                //           // Text(
                                                //           //   data['course'].toString() == 'null' ? '' : data['course'].toString(),
                                                //           //   style: TextStyle(fontWeight: FontWeight.w400, fontSize: Get.width / 30, color: textblackColor.withOpacity(0.5)),
                                                //           // ),
                                                //           SizedBox(height: 10),
                                                //           Text(data['testimonial'].toString(), style: TextStyle(fontWeight: FontWeight.w400, fontSize: Get.width / 31, color: textblackColor.withOpacity(0.5))),
                                                //         ],
                                                //       ),
                                                //     ),
                                                //   );
                                                // }
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 12),
                                                child: Column(
                                                  children: [
                                                    SizedBox(height: 5),
                                                    Row(
                                                      children: [
                                                        Column(
                                                          children: [
                                                            SizedBox(
                                                              // width: Get.width / 2.4,
                                                              child: Text(
                                                                data['title'].toString(),
                                                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 25),
                                                                maxLines: 1,
                                                              ),
                                                            ),
                                                            SizedBox(height: 5),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Stack(
                                                      alignment: Alignment.topCenter,
                                                      children: [
                                                        Container(
                                                          // margin: EdgeInsets.only(left: index == 0 ? 10 : 2.5, right: index == (controller.homedata2['testimonials'].length - 1) ? 10 : 2.5),
                                                          margin: EdgeInsets.only(top: 30),
                                                          decoration: BoxDecoration(
                                                            // color: Colors.blue.withValues(alpha: .2),
                                                            // borderRadius: BorderRadius.circular(15),
                                                            image: DecorationImage(image: AssetImage('assets/bg/testimonial_bg.png'), fit: BoxFit.cover),
                                                          ),
                                                          padding: EdgeInsets.all(10),
                                                          width: Get.width / 2.0,
                                                          height: Get.width / 3.6,
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              SizedBox(height: 30),
                                                              SingleChildScrollView(
                                                                child: Text(
                                                                  data['feedback'].toString(),
                                                                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: Get.width / 31, color: textblackColor.withOpacity(0.5)),
                                                                  maxLines: 3,
                                                                ),
                                                              ),
                                                              // if (isLongReview)
                                                              //   Padding(
                                                              //     padding: const EdgeInsets.only(top: 2.0),
                                                              //     child: GestureDetector(
                                                              //       onTap: () {
                                                              //         Get.dialog(
                                                              //           AlertDialog(
                                                              //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                                              //             content: Column(
                                                              //               mainAxisSize: MainAxisSize.min,
                                                              //               children: [
                                                              //                 ClipRRect(
                                                              //                   borderRadius: BorderRadius.circular(30),
                                                              //                   child:
                                                              //                   // Image.network(
                                                              //                   //   data['photo'].toString(),
                                                              //                   Image.asset(
                                                              //                     'assets/temp/review.webp',
                                                              //                     width: Get.width / 3,
                                                              //                     height: Get.width / 3,
                                                              //                     fit: BoxFit.cover,
                                                              //                     // errorBuilder: (a, b, c) {
                                                              //                     //   return Image.asset('assets/images/placeholder_square.png', width: Get.width / 3, height: Get.width / 3);
                                                              //                     // },
                                                              //                   ),
                                                              //                 ),
                                                              //                 SizedBox(height: 10),
                                                              //                 Text(data['testimonial'].toString(), style: TextStyle(fontSize: Get.width / 30)),
                                                              //               ],
                                                              //             ),
                                                              //           ),
                                                              //         );
                                                              //       },
                                                              //       child: Text('Read More', style: TextStyle(fontSize: Get.width / 30)),
                                                              //     ),
                                                              //   ),
                                                            ],
                                                          ),
                                                        ),
                                                        Positioned(
                                                          top: 0,
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(30),
                                                              border: Border.all(color: textblackColor.withOpacity(0.15)),
                                                            ),
                                                            child: ClipRRect(
                                                              borderRadius: BorderRadius.circular(30),
                                                              // child: Image.network(
                                                              // data['photo'].toString(),
                                                              // child: Image.network(
                                                              //   data['image'],
                                                              //   width: Get.width / 9,
                                                              //   height: Get.width / 9,
                                                              //   fit: BoxFit.cover,
                                                              //   errorBuilder: (a, b, c) {
                                                              //     return Image.asset('assets/images/placeholder_square.webp', width: Get.width / 9,
                                                              //         fit: BoxFit.cover, height: Get.width / 9);
                                                              //   },
                                                              // ),
                                                              child: Image.asset('assets/img/user_2.png', height: Get.width / 9),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                SizedBox(height: 20),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Image.asset('assets/img/queries.png', fit: BoxFit.cover),
                                ),

                                SizedBox(height: 10),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Image.asset('assets/img/contact_call.png', fit: BoxFit.cover),
                                ),
                                SizedBox(height: Get.height * 0.1),
                              ],
                            ),
                          ),
                        ),
                        // const SizedBox(height: 5),
                        // Divider(
                        //   thickness: 0.2,
                        // ),
                      ],
                    ),
                  ),
                ),
            bottomNavigationBar:
                // controller.iscoursedetailsLoad
                //     ? loader()
                //     :
                Container(
                  height: Get.height / 9.6,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: textblackColor.withOpacity(0.06), blurRadius: 5, spreadRadius: 1)],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // SizedBox(height: Get.height * 0.02),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // if (controller.coursedetails['is_enrolled'].toString() == "1") {
                                //   mycourse_controller.update_course(controller.coursedetails['course']['id'].toString());
                                // }
                                // else if (controller.coursedetails['is_enrolled'].toString() == "0") {
                                //   controller.enrollCourse(controller.coursedetails['course']['id'].toString());
                                // } else {
                                //   print("Some thing went wrong: ${controller.coursedetails[0]['is_enrolled'].toString()}");
                                // }
                                CourseController().selectedCourse.value = widget.data['title'].toString();
                                CourseController().update();
                                GetStorage().write('home_index', 1);
                                Get.offAll(() => dashboard());
                                // showInfo('Info', 'Not available now');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: primaryColor),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 18),
                              ),
                              child: Text(
                                // controller.coursedetails['is_enrolled'].toString() == "1" ? "View Course" :
                                // "Talk to our Experts",
                                "Free Enroll",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: primaryColor),
                              ),
                            ),
                          ),

                          // if (GetStorage()
                          //     .read('pay_version')
                          //     .toString() ==
                          //     "false")
                          SizedBox(width: 10),

                          // if (GetStorage().read('pay_version').toString() == "false"
                          // && controller.coursedetails['course']['is_purchased'].toString() == "0"
                          // )
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // if (controller.coursedetails['is_enrolled'].toString() == "1") {
                                //   mycourse_controller.update_course(controller.coursedetails['course']['id'].toString());
                                // }
                                // else if (controller.coursedetails['is_enrolled'].toString() == "0") {
                                //   controller.enrollCourse(controller.coursedetails['course']['id'].toString());
                                // } else {
                                //   print("Some thing went wrong: ${controller.coursedetails[0]['is_enrolled'].toString()}");
                                // }
                                Get.to(() => Package(course_id: controller.coursedetails[0]['course']['id'].toString(), courseData: controller.coursedetails[0]['course']));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: primaryColor),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 18),
                              ),
                              child: Text(
                                // controller.coursedetails['is_enrolled'].toString() == "1" ? "View Course" :
                                "Buy Now",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textwhiteColor),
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
      },
    );
  }

  Widget featurePoint(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          // Image.asset('assets/icons/tick2.png', width: 20, height: 20),
          Icon(Icons.done, color: primaryColor, size: Get.width / 20),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              // color: Colors.yellow,
              child: Text(
                text,
                style: TextStyle(fontSize: Get.width / 28, fontWeight: FontWeight.w600, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget for Feature Points
}
