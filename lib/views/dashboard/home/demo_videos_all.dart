import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/components/constants.dart';

import '../../../viewmodels/homecontroller.dart';
import '../account/notifications.dart';
import '../dashboard.dart';
import '../player/player_page.dart';
import 'course_details.dart';

class view_all_demo_videos extends StatefulWidget {
  const view_all_demo_videos({super.key});

  @override
  State<view_all_demo_videos> createState() => _view_all_demo_videosState();
}

class _view_all_demo_videosState extends State<view_all_demo_videos> {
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
            child: Column(
              children: [
                AppBar(
                  backgroundColor: const Color(0xff00ffffff),
                  surfaceTintColor: const Color(0xff00ffffff),
                  automaticallyImplyLeading: true,
                  title: Text(
                    'Demo Videos',
                    style: TextStyle(fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis, fontSize: Get.width / 22, color: textblackColor),
                    maxLines: 1,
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
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [

                        const SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: GridView.builder(
                            physics: ScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: controller.homedata[0]['demo_videos'].length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(childAspectRatio: 1 / 0.55, crossAxisCount: 2, mainAxisSpacing: 20, crossAxisSpacing: 10),
                            padding: EdgeInsets.all(0),
                            itemBuilder: (BuildContext context, int index) {
                              // Map data = controller.filteredCourseData[index];
                              Map data = controller.homedata[0]['demo_videos'][index];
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
                                      // margin: EdgeInsets.only(right: 12),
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
                                        // margin: EdgeInsets.only(right: 12),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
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
                        SizedBox(height: 150),
                      ],
                    ),
                  ),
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
