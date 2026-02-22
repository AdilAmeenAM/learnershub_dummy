import 'package:learnershub/components/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../login.dart';

class onboarding extends StatefulWidget {
  const onboarding({super.key});

  @override
  State<onboarding> createState() => _boardingState();
}

class _boardingState extends State<onboarding> {
  String? sel_language;

  PageController controller = PageController(viewportFraction: 1, keepPage: true);
  PageController controller2 = PageController(viewportFraction: 1, keepPage: true);
  int currentPage = 0;
  List<Map<String, String>> splashData = [
    {
      "title": "Master Commerce, One Lesson at a Time",
      "text": "Join our expert-led institute to learn core commerce subjects like Accounting, Economics, Business Studies, and more  all from the comfort of your phone.",
      "image": "assets/onboard/onb_1.webp",
      "color": "0xff6481A8",
    },
    {
      "title": "Track Your Learning, Anytime, Anywhere",
      "text": "Flexible learning with progress tracking, bookmarks, revision tools, and offline access. Your study schedule, your way.",
      "image": "assets/onboard/onb_2.webp",
      "color": "0xff8982C4",
    },
    {"title": " Learn Commerce the Smarter Way", "text": "Interactive video lessons, realworld examples & simplified concepts all in one app.", "image": "assets/onboard/onb_3.webp", "color": "0xff16B09C"},
  ];

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   backgroundColor: textwhiteColor,
    //   body: Container(
    //     child: Column(
    //       mainAxisAlignment: MainAxisAlignment.start,
    //       children: <Widget>[
    //         Container(
    //           color: Colors.yellow,
    //           width: Get.width,
    //           height: Get.height / 2.3,
    //           alignment: Alignment.center,
    //           child: PageView.builder(
    //             physics: const NeverScrollableScrollPhysics(),
    //             controller: controller,
    //             onPageChanged: (value) {
    //               setState(() {
    //                 currentPage = value;
    //               });
    //             },
    //             itemCount: splashData.length,
    //             itemBuilder: (context, index) => Image.asset(splashData[index]["image"].toString(),fit: BoxFit.cover,),
    //           ),
    //         ),
    //
    //         Expanded(
    //           child: Container(
    //             padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
    //             margin: const EdgeInsets.symmetric(horizontal: 20),
    //             child: Column(
    //               children: [
    //                 SizedBox(height: Get.height / 20),
    //                 Expanded(
    //                   child: Container(
    //                     padding: EdgeInsets.symmetric(horizontal: Get.width / 50),
    //                     alignment: Alignment.center,
    //                     // padding: EdgeInsets.symmetric(horizontal: 20),
    //                     child: PageView.builder(
    //                       // physics: NeverScrollableScrollPhysics(),
    //                       controller: controller2,
    //                       physics: const NeverScrollableScrollPhysics(),
    //                       // pageSnapping: false,
    //                       onPageChanged: (value) {
    //                         setState(() {
    //                           currentPage = value;
    //                         });
    //                       },
    //                       itemCount: splashData.length,
    //                       itemBuilder: (context, index) => Column(
    //                         mainAxisAlignment: MainAxisAlignment.start,
    //                         children: <Widget>[
    //
    //                           Container(
    //                             width: Get.width/1.2,
    //                             child: Text(
    //                               splashData[index]["title"].toString(),
    //                               style: TextStyle(
    //                                 fontSize: Get.width/17,
    //                                 color: textblackColor,
    //                                 fontFamily: font_regular,
    //                                 fontWeight: FontWeight.w600,
    //                               ),
    //                               textAlign: TextAlign.center,
    //                             ),
    //                           ),
    //
    //                           SizedBox(height: 15,),
    //                           Container(
    //                             width: Get.width/1.2,
    //                             // color: Colors.yellow,
    //                             child:  Text(
    //                               splashData[index]["text"].toString(),
    //                               textAlign: TextAlign.center,
    //                               style: TextStyle(
    //                                 color: textblackColor,
    //                                 fontSize: Get.width/35,
    //                               ),
    //                             ),
    //                           ),
    //
    //                         ],
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //                 SizedBox(height: Get.height / 50),
    //                 Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(splashData.length, (index) => buildDot(index: index))),
    //                 SizedBox(height: Get.height / 09),
    //                 Container(
    //                   padding: const EdgeInsets.symmetric(horizontal: 10),
    //                   child: Row(
    //                     children: [
    //                       // if(currentPage > 0)
    //                       //   Expanded(
    //                       //   child: GestureDetector(
    //                       //     onTap: (){
    //                       //
    //                       //       if(currentPage > 0)
    //                       //       {
    //                       //         // controller.jumpToPage(currentPage+1); // for regular jump
    //                       //         controller.animateToPage(currentPage-1, curve: Curves.easeInOut, duration: Duration(milliseconds: 700),); // for animated jump. Requires a curve and a duration
    //                       //         controller2.animateToPage(currentPage-1, curve: Curves.easeInOut, duration: Duration(milliseconds: 700),); // for animated jump. Requires a curve and a duration
    //                       //       }
    //                       //
    //                       //     },
    //                       //     child: Container(
    //                       //       decoration: BoxDecoration(
    //                       //           color: textwhiteColor,
    //                       //           borderRadius: BorderRadius.circular(1000),
    //                       //           border: Border.all(color: primaryColor)
    //                       //       ),
    //                       //       alignment: Alignment.center,
    //                       //       padding: EdgeInsets.all(15),
    //                       //       child: Text("Prev",style: TextStyle(color: primaryColor,fontFamily: font_semibold),),
    //                       //     ),
    //                       //   ),
    //                       // ),
    //
    //                       // if(currentPage < 2)
    //                       Expanded(
    //                         child: GestureDetector(
    //                           onTap: () {
    //                             if (currentPage < 2) {
    //                               // controller.jumpToPage(currentPage+1); // for regular jump
    //                               controller.animateToPage(currentPage + 1, curve: Curves.easeInOut, duration: const Duration(milliseconds: 700)); // for animated jump. Requires a curve and a duration
    //                               controller2.animateToPage(currentPage + 1, curve: Curves.easeInOut, duration: const Duration(milliseconds: 700)); // for animated jump. Requires a curve and a duration
    //                             } else {
    //                               print("next ---page--------");
    //                               GetStorage().write('onboarding', 'false');
    //                               Get.offAll(() => login());
    //                             }
    //                           },
    //                           child: Container(
    //                             margin: const EdgeInsets.only(left: 10),
    //                             decoration: BoxDecoration(
    //                               color: secondaryColor,
    //                               borderRadius: BorderRadius.circular(15),
    //                               // border: Border.all(color: primaryColor)
    //                             ),
    //                             alignment: Alignment.center,
    //                             padding: const EdgeInsets.all(18),
    //                             child: Text(currentPage < 2 ? "Continue" : "Get Started", style: TextStyle(color: textwhiteColor, fontFamily: font_bold)),
    //                           ),
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //                 SizedBox(height: Get.height / 60),
    //               ],
    //             ),
    //           ),
    //         ),
    //         const SizedBox(height: 30),
    //       ],
    //     ),
    //   ),
    // );
    return Scaffold(
      backgroundColor: textwhiteColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Define responsive breakpoints
          bool isDesktop = constraints.maxWidth > 800;

          // Calculate responsive dimensions
          double screenWidth = MediaQuery.of(context).size.width;
          double screenHeight = MediaQuery.of(context).size.height;

          // Responsive container width for desktop/web
          double containerWidth = isDesktop ? 600 : screenWidth;

          return Center(
            child: Container(
              width: containerWidth,
              alignment: Alignment.topCenter,
              // REMOVED: height: screenHeight, // This was preventing scrolling
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Fixed top section (image)
                    Container(
                      height: isDesktop ? 400 : screenHeight / 2,
                      child: PageView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: controller,
                        onPageChanged: (value) {
                          setState(() {
                            currentPage = value;
                          });
                        },
                        itemCount: splashData.length,
                        itemBuilder: (context, index) => Image.asset(splashData[index]["image"].toString(), fit: BoxFit.fitHeight),
                      ),
                    ),

                    // Content section
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: isDesktop ? 40 : 12),
                      margin: EdgeInsets.symmetric(horizontal: isDesktop ? 0 : 20),
                      child: Column(
                        children: [
                          SizedBox(height: isDesktop ? 30 : 20),

                          // Content area - Remove fixed height to allow natural sizing
                          Container(
                            height: screenHeight / 3,
                            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : screenWidth / 50),
                            child: PageView.builder(
                              controller: controller2,
                              physics: const NeverScrollableScrollPhysics(),
                              // Add shrinkWrap to allow PageView to size itself
                              // shrinkWrap: true,
                              onPageChanged: (value) {
                                setState(() {
                                  currentPage = value;
                                });
                              },
                              itemCount: splashData.length,
                              itemBuilder: (context, index) => SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min, // Important for proper sizing
                                  children: <Widget>[
                                    Container(
                                      width: isDesktop ? 500 : screenWidth / 1.2,
                                      child: Text(
                                        splashData[index]["title"].toString(),
                                        style: TextStyle(fontSize: 20, color: textblackColor, fontFamily: font_regular, fontWeight: FontWeight.w600),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),

                                    const SizedBox(height: 15),
                                    Container(
                                      width: isDesktop ? 500 : screenWidth / 1.2,
                                      child: Text(
                                        splashData[index]["text"].toString(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: textblackColor, fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // SizedBox(height: isDesktop ? 20 : 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(splashData.length, (index) => buildDot(index: index)),
                          ),
                          SizedBox(height: isDesktop ? 30 : 20),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      if (currentPage < 2) {
                                        controller.animateToPage(currentPage + 1, curve: Curves.easeInOut, duration: const Duration(milliseconds: 700));
                                        controller2.animateToPage(currentPage + 1, curve: Curves.easeInOut, duration: const Duration(milliseconds: 700));
                                      } else {
                                        print("next ---page--------");
                                        GetStorage().write('onboarding', 'false');
                                        Get.offAll(() => login());
                                      }
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(left: 10),
                                      decoration: BoxDecoration(color: secondaryColor, borderRadius: BorderRadius.circular(15)),
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.all(isDesktop ? 20 : 18),
                                      child: Text(
                                        currentPage < 2 ? "Continue" : "Get Started",
                                        style: TextStyle(color: textwhiteColor, fontFamily: font_bold, fontSize: isDesktop ? 16 : null),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: isDesktop ? 20 : 15),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  AnimatedContainer buildDot({int? index}) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      margin: EdgeInsets.only(right: 5),
      height: 9,
      width: currentPage == index ? 50 : 9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        // shape: BoxShape.circle,
        color: currentPage == index ? secondaryColor : textblackColor.withOpacity(0.15),
        // borderRadius: BorderRadius.circular(1000),
      ),
    );
  }
}
