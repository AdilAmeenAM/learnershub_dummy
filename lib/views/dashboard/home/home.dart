import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/views/dashboard/home/course_all.dart';
import 'package:learnershub/views/dashboard/home/demo_videos_all.dart';

import '../../../viewmodels/homecontroller.dart';
import '../account/notifications.dart';
import '../dashboard.dart';
import '../player/player_page.dart';
import 'course_details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Homecontroller controller = Get.put(Homecontroller());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Homecontroller>(
      builder: (controller) {
        return Scaffold(
          // drawer: controller.ishomeloading ? SizedBox() : main_drawer(data: [controller.homedata[0]["user_data"]], practice: controller.homedata[0]["practice"].toString()),
          // key: controller.scaffoldkey,
          backgroundColor: textwhiteColor,
          body:
              // controller.ishomeloading
              //     ? loader()
              //     :
              Container(
                width: Get.width,
                height: Get.height,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    // colors: [primaryColor.withValues(alpha: .99), primaryColor, textwhiteColor, textwhiteColor],
                    colors: [Color(0xFF045087), Color(0xFF045087).withValues(alpha: .8), textwhiteColor, textwhiteColor],
                    stops: [0, 0.1, 0.3, 1],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Container(
                          // decoration: BoxDecoration(
                          //   image: DecorationImage(
                          //     // image: AssetImage("assets/bg/appbar_bg.png"),
                          //     image: AssetImage("assets/bg/home_appbar_bg.webp"),
                          //     // image: AssetImage("assets/bg/home_appbar_bg.png"),
                          //     fit: BoxFit.cover,
                          //   ),
                          // ),
                          child: Column(
                            children: [
                              Container(
                                child: AppBar(backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent, toolbarHeight: 20, leadingWidth: 0, leading: Container()),
                              ),

                              // Container(child: AppBar(backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent, toolbarHeight: 10, leadingWidth: 0, leading: Container())),
                              Container(
                                child: Stack(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                // controller.scaffoldkey.currentState!.openDrawer();
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 15),
                                                child: Image.asset('assets/logo/logo_transp.png', width: Get.width / 12, color: textwhiteColor),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                Get.to(() => notifications());
                                              },
                                              child: Container(child: Image.asset('assets/img/notification.png', width: Get.width / 12)),
                                            ),
                                            SizedBox(width: Get.width / 30),
                                            GestureDetector(
                                              onTap: () {
                                                GetStorage().write('home_index', 3);
                                                Get.offAll(() => dashboard());
                                              },
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(40),
                                                child: Image.asset(
                                                  // 'assets/icons/bell.png',
                                                  'assets/img/user_2.png',
                                                  width: Get.width / 12,
                                                  // color: textwhiteColor,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 20),
                                          ],
                                        ),
                                      ],
                                    ),

                                    // Align(
                                    //   alignment: Alignment.center,
                                    //   child: Container(padding: EdgeInsets.symmetric(horizontal: 11), child: Image.asset('assets/logo/logo_transp_white.png', width: Get.width / 10)),
                                    // ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 10),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(height: 25),

                                // banner
                                if (controller.homedata[0]["banner"].isNotEmpty)
                                  Column(
                                    children: [
                                      SizedBox(height: 10),
                                      Container(
                                        // padding: EdgeInsets.symmetric(horizontal: 15),
                                        color: Colors.transparent,
                                        child: CarouselSlider.builder(
                                          carouselController: controller.carouselcontroller,
                                          itemCount: controller.homedata[0]["banner"].length,
                                          itemBuilder: (context, index, ind) {
                                            return GestureDetector(
                                              onTap: () {
                                                // if(controller.homedata['main_banner'][index]['url'].toString() != "")
                                                // {
                                                //   launchURL(controller.homedata['main_banner'][index]['url'].toString());
                                                // }
                                              },
                                              child: SizedBox(
                                                width: Get.width,
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(10),
                                                  child: Image.asset(index == 0 ? 'assets/temp/banner1.png' : 'assets/temp/banner2.png', fit: BoxFit.cover),
                                                  // child: CachedNetworkImage(
                                                  //   imageUrl: controller.homedata[0]["banner"][index]["thumbnail"].toString(),
                                                  //   // Image.asset(index == 0 ? 'assets/temp/temp_banner.png' : 'assets/temp/temp_banner.png',
                                                  //   fit: BoxFit.cover,
                                                  //   errorWidget: (a, b, c) {
                                                  //     return Image.asset('assets/img/placeholder_banner.webp', fit: BoxFit.cover);
                                                  //   },
                                                  // ),
                                                ),
                                              ),
                                            );
                                          },
                                          options: CarouselOptions(
                                            height: 150,
                                            // aspectRatio: 16 / 9,
                                            viewportFraction: 0.80,
                                            initialPage: 0,
                                            enableInfiniteScroll: true,
                                            reverse: false,
                                            autoPlay: true,
                                            autoPlayInterval: Duration(seconds: 3),
                                            autoPlayAnimationDuration: Duration(milliseconds: 800),
                                            autoPlayCurve: Curves.linear,
                                            enlargeCenterPage: true,
                                            scrollDirection: Axis.horizontal,
                                            onPageChanged: (indexx, reason) {
                                              setState(() {
                                                controller.carouselindex = indexx;
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                      Container(
                                        // padding: EdgeInsets.all(10),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: controller.homedata[0]["banner"].asMap().entries.map<Widget>((entry) {
                                            return AnimatedContainer(
                                              duration: Duration(milliseconds: 500),
                                              width: controller.carouselindex == entry.key ? 40 : 6,
                                              height: 6.0,
                                              margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                                              // width: currentPage == index ? 30 : 15,
                                              decoration: BoxDecoration(color: controller.carouselindex == entry.key ? primaryColor : Color(0xFFD8D8D8), borderRadius: BorderRadius.circular(1000)),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ],
                                  ),

                                SizedBox(height: 15),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Popular Courses",
                                        style: TextStyle(fontWeight: FontWeight.w700, fontFamily: font_bold, fontSize: Get.width / 22),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Get.to(view_all_course());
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
                                // SizedBox(height: 10),
                                Container(
                                  // color: Colors.yellow,
                                  width: Get.width,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        ...controller.homedata[0]['courses'].asMap().entries.map((entry) {
                                          // final index = entry.key;
                                          final program = entry.value;
                                          return FilterButton(
                                            label: program['title'],
                                            isSelected: controller.selectedProgramId == int.parse(program['id']),
                                            onTap: () => setState(() {
                                              // log(index.toString());
                                              controller.selectedProgramId = int.parse(program['id']);
                                              controller.update();
                                              // controller.selectedProgramId = index;
                                              // controller.filteredCourses = controller.getFilteredCourses();
                                              // log(controller.filteredCourses.toString());
                                            }),
                                          );
                                        }),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: GridView.builder(
                                    physics: ScrollPhysics(),
                                    shrinkWrap: true,
                                    // itemCount: controller.homedata[0]['courses'][0]['course_types'].length > 4 ? 4 : controller.homedata[0]['courses'][0]['course_types'].length,
                                    // itemCount: controller.filteredCourseData.length,
                                    itemCount: controller.filteredCourseData.length > 2 ? 2 : controller.filteredCourseData.length,
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(childAspectRatio: 2 / 1.5, crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10),
                                    padding: EdgeInsets.all(0),
                                    itemBuilder: (BuildContext context, int index) {
                                      Map data = controller.filteredCourseData[index];
                                      return GestureDetector(
                                        onTap: () {
                                          Get.to(course_details(data: data, course_id: '',));
                                        },
                                        child: SizedBox(
                                          width: Get.width,
                                          height: Get.width / 4,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(20),
                                            // child: CachedNetworkImage(imageUrl: data['cover_image'].toString(), fit: BoxFit.fitWidth, errorWidget: (context, url, error) => Image.asset("assets/images/placeholder_square.png", fit: BoxFit.cover)),
                                            // child: Image.asset(index == 0 ? 'assets/temp/course_1.png' : 'assets/temp/course_2.png', fit: BoxFit.fitWidth),
                                            child: Image.asset(data['thumbnail'].toString(), fit: BoxFit.fitWidth),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(height: 4, width: Get.width, color: Colors.black.withValues(alpha: .03)),
                                SizedBox(height: 20),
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
                                          Get.to(() => player_page(data: {}, video_url: data['video_url'].toString(),));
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
                                                  color: Colors.black.withValues(alpha: 0.1)
                                                  // gradient: LinearGradient(
                                                  //   colors: [Colors.black.withValues(alpha: .7), Colors.black.withValues(alpha: 0.3), Colors.transparent],
                                                  //   begin: AlignmentDirectional.bottomCenter,
                                                  //   end: AlignmentDirectional.topCenter,
                                                  //   stops: [0, 0.5, 1],
                                                  // ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              bottom: 0,
                                              left: 0,
                                              right: 0,
                                              child: Icon(Icons.play_circle_fill_rounded,color: textwhiteColor,)
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 20),
                                SizedBox(height: 20),
                                Container(height: 4, width: Get.width, color: Colors.black.withValues(alpha: .03)),
                                SizedBox(height: 20),
                                if (controller.homedata[0]['testimonials'].isNotEmpty
                                    // && GetStorage().read('pay_version').toString() == "false"
                                )
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                     Container(
                                        height: 180,
                                       padding: EdgeInsets.symmetric(horizontal: 15),
                                        child: ListView.builder(
                                          physics: ScrollPhysics(),
                                          scrollDirection: Axis.horizontal,
                                          padding: EdgeInsets.all(0),
                                          shrinkWrap: true,
                                          itemCount: controller.homedata[0]['testimonials'].length,
                                          itemBuilder: (BuildContext context, int index) {
                                            Map data = controller.homedata[0]['testimonials'][index];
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
                                                              child: Text(data['title'].toString(), style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 25), maxLines: 1),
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
                                                            image: DecorationImage(image: AssetImage('assets/bg/testimonial_bg.png'),fit: BoxFit.cover)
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
                                                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), border: Border.all(color: textblackColor.withOpacity(0.15))),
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
                                                            child: Image.asset(index == 0 ? 'assets/temp/review2.png': index == 1 ? 'assets/temp/review1.png': 'assets/img/user_2.png', height: Get.width / 9),
                                                          ),
                                                        ),)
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
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Image.asset('assets/img/queries.png', fit: BoxFit.cover),
                                ),

                                SizedBox(height: 10),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Image.asset('assets/img/contact_call.png', fit: BoxFit.cover),
                                ),
                                SizedBox(height: 150),
                              ],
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
    );
  }
}

class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterButton({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        backgroundColor: Colors.blue.withValues(alpha: .1),
        selectedColor: primaryColor,
        showCheckmark: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.transparent),
        ),
        chipAnimationStyle: ChipAnimationStyle(
          selectAnimation: AnimationStyle(curve: Curves.easeInOut, duration: Duration(milliseconds: 500)),
        ),
        label: Text(
          label,
          style: TextStyle(color: isSelected ? textwhiteColor : primaryColor, fontFamily: isSelected ? font_bold : font_regular),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20),
        selected: isSelected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
