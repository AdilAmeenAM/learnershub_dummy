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

class view_all_course extends StatefulWidget {
  const view_all_course({super.key});

  @override
  State<view_all_course> createState() => _view_all_courseState();
}

class _view_all_courseState extends State<view_all_course> {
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
                    '',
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
                                  final index = entry.key;
                                  final program = entry.value;
                                  return FilterButton(
                                    label: program['title'],
                                    isSelected: controller.selectedProgramId == int.parse(program['id']),
                                    onTap: () => setState(() {
                                      log(index.toString());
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
                            itemCount: controller.filteredCourseData.length,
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
