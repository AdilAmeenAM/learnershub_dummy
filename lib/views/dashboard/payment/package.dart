import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';
import '../../../viewmodels/planscontroller.dart';
import 'checkout.dart';

class Package extends StatefulWidget {
  String course_id;
  Map courseData;

  Package({super.key, required this.course_id, required this.courseData});

  @override
  State<Package> createState() => _PackageState();
}

class _PackageState extends State<Package> {
  Plancontroller controller = Get.put(Plancontroller());

  @override
  void initState() {
    controller.getPackages(widget.course_id);
    controller.selectedIndex = 0;
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Plancontroller>(
      builder: (controller) {
        return Scaffold(
          // appBar:  AppBar(
          //   backgroundColor: bgColor,
          //   surfaceTintColor: bgColor,
          //   automaticallyImplyLeading: true,
          //   title: Container(
          //     child: Text('Package', style: TextStyle(fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis, fontSize: Get.width / 22, color: textblackColor), maxLines: 2, textAlign: TextAlign.start),
          //   ),
          //   centerTitle: true,
          // ),
          backgroundColor: textwhiteColor,
          body:
              // controller.isPackagesLoading
              //   ? loader()
              //   :
              Container(
                decoration: BoxDecoration(
                  // gradient: LinearGradient(
                  //     colors: [
                  //       Color(0xffD0C1D3),
                  //       // primarylightColor.withValues(alpha: .15),
                  //       // primaryColor,
                  //       // primaryColor.withValues(alpha: .35),
                  //       textwhiteColor,
                  //       textwhiteColor,
                  //     ],
                  //     begin: Alignment.topCenter,
                  //     end: Alignment.center
                  // ),
                ),
                child: Column(
                  children: [
                    AppBar(
                      backgroundColor: Colors.transparent,
                      surfaceTintColor: Colors.transparent,
                      automaticallyImplyLeading: true,
                      title: Container(
                        child: Text(
                          'Choose your plan',
                          style: TextStyle(fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis, fontSize: Get.width / 22, color: textblackColor),
                          maxLines: 2,
                          textAlign: TextAlign.start,
                        ),
                      ),
                      // centerTitle: true,
                      leading: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Icon(CupertinoIcons.left_chevron),
                      ),
                    ),

                    Expanded(
                      child: Stack(
                        children: [
                          SingleChildScrollView(
                            child: Column(
                              children: [
                                // const SizedBox(height: 25),
                                controller.packagesList.isEmpty
                                    ? Container(height: Get.width, width: Get.width, child: Text("No Plans Found"), alignment: Alignment.center)
                                    : ListView.builder(
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: controller.packagesList.length,
                                        itemBuilder: (context, index) {
                                          Map data = controller.packagesList[index];
                                          return GestureDetector(
                                            onTap: () {
                                              if (controller.selectedIndex != index) {
                                                controller.selectedIndex = index;
                                                controller.selectedEmi = null;
                                                controller.update();
                                              }
                                            },
                                            child: Stack(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(10),
                                                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                                  // width: Get.width,
                                                  decoration: controller.selectedIndex == index
                                                      ? BoxDecoration(
                                                          // border: Border.all(color: controller.selectedIndex == index ? primaryColor : Colors.black, width: controller.selectedIndex == index ? 1.2 : 0.5),
                                                          borderRadius: BorderRadius.circular(8),

                                                          color: primaryColor,
                                                          image: DecorationImage(image: AssetImage('assets/bg/package_bg.png'), fit: BoxFit.fitHeight, alignment: Alignment.centerRight),
                                                          // gradient: LinearGradient(
                                                          //   colors: controller.selectedIndex == index
                                                          //       ? [
                                                          //           // primaryColor2,
                                                          //           Color(0xffDCCAE0),
                                                          //           textwhiteColor,
                                                          //           textwhiteColor,
                                                          //         ]
                                                          //       : [textwhiteColor, textwhiteColor],
                                                          //   begin: Alignment.topCenter,
                                                          //   end: Alignment.bottomCenter,
                                                          // ),
                                                          // boxShadow: controller.selectedIndex == index ?
                                                          // [BoxShadow(color: Colors.black.withValues(alpha: 0.3),blurRadius: 6,spreadRadius: 2)] : []
                                                        )
                                                      : BoxDecoration(
                                                          // border: Border.all(color: controller.selectedIndex == index ? primaryColor : Colors.black, width: controller.selectedIndex == index ? 1.2 : 0.5),
                                                          borderRadius: BorderRadius.circular(8),
                                                          color: containerBgColor2,
                                                          // gradient: LinearGradient(
                                                          //   colors: controller.selectedIndex == index
                                                          //       ? [
                                                          //           // primaryColor2,
                                                          //           Color(0xffDCCAE0),
                                                          //           textwhiteColor,
                                                          //           textwhiteColor,
                                                          //         ]
                                                          //       : [textwhiteColor, textwhiteColor],
                                                          //   begin: Alignment.topCenter,
                                                          //   end: Alignment.bottomCenter,
                                                          // ),
                                                          // boxShadow: controller.selectedIndex == index ?
                                                          // [BoxShadow(color: Colors.black.withValues(alpha: 0.3),blurRadius: 6,spreadRadius: 2)] : []
                                                        ),
                                                  child: controller.selectedIndex == index
                                                      ? Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            // const SizedBox(height:20,),
                                                            const SizedBox(height: 10),
                                                            Row(
                                                              children: [
                                                                Container(
                                                                  // color: Colors.yellow,
                                                                  constraints: BoxConstraints(
                                                                    maxWidth: Get.width / 1.9,
                                                                    // minWidth: Get.width / 1.9,
                                                                  ),
                                                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                                                  child: Text(
                                                                    data['title'].toString(),
                                                                    style: TextStyle(fontFamily: font_bold, fontSize: 18, color: textwhiteColor),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  decoration: BoxDecoration(
                                                                    gradient: LinearGradient(colors: [Color(0xffE8BA46), Color(0xffFF7888)], begin: Alignment.centerLeft, end: Alignment.centerRight),
                                                                    borderRadius: BorderRadius.circular(40),
                                                                  ),
                                                                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
                                                                  child: Text(
                                                                    "${data['duration'].toString()} Days",
                                                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 30, color: textwhiteColor),
                                                                  ),
                                                                ),
                                                                Spacer(),
                                                                Icon(Icons.keyboard_arrow_up, color: textwhiteColor, size: 26),
                                                              ],
                                                            ),

                                                            // const SizedBox(height: 5,),
                                                            // Row(
                                                            //   children: [
                                                            //     const SizedBox(width: 5,),
                                                            //     Icon(Icons.access_time,size: 15,),
                                                            //     const SizedBox(width: 10),
                                                            //     Text( "${data['duration'].toString()} Days",style: TextStyle(fontWeight: FontWeight.w600,fontSize: Get.width/30),),
                                                            //
                                                            //   ],
                                                            // ),
                                                            // const SizedBox(height: 15),
                                                            // data['payable_amount'].toString() == 'null'
                                                            //     ? Padding(
                                                            //         padding: const EdgeInsets.only(left: 8.0),
                                                            //         child: Row(
                                                            //           children: [
                                                            //             Text(
                                                            //               "₹ ${data['actual_amount'].toString()}",
                                                            //               style: TextStyle(fontFamily: font_regular, fontSize: Get.width / 22, fontWeight: FontWeight.w700, color: textwhiteColor),
                                                            //             ),
                                                            //           ],
                                                            //         ),
                                                            //       )
                                                            //     : Padding(
                                                            //         padding: const EdgeInsets.only(left: 8.0),
                                                            //         child: Row(
                                                            //           children: [
                                                            //             Text(
                                                            //               "₹ ${data['payable_amount'].toString()}",
                                                            //               style: TextStyle(fontFamily: font_regular, fontSize: Get.width / 22, fontWeight: FontWeight.w700, color: textwhiteColor),
                                                            //             ),
                                                            //             const SizedBox(width: 15),
                                                            //             Text(
                                                            //               "₹ ${data['actual_amount'].toString()}",
                                                            //               style: TextStyle(decoration: TextDecoration.lineThrough, decorationColor: textwhiteColor, color: textwhiteColor, fontSize: Get.width / 25),
                                                            //             ),
                                                            //           ],
                                                            //         ),
                                                            //       ),
                                                            const SizedBox(height: 15),

                                                            if (data['description'].isNotEmpty && data['description'] != null && controller.selectedIndex == index)
                                                              ListView.builder(
                                                                shrinkWrap: true,
                                                                physics: const NeverScrollableScrollPhysics(),
                                                                itemCount: data['description'].length,
                                                                itemBuilder: (context, index) {
                                                                  return Container(
                                                                    margin: const EdgeInsets.only(bottom: 10),
                                                                    child: Row(
                                                                      children: [
                                                                        const SizedBox(width: 10),
                                                                        Image.asset("assets/icons/selected.png", height: 15),
                                                                        const SizedBox(width: 10),
                                                                        SizedBox(
                                                                          width: Get.width / 1.6,
                                                                          child: Text(
                                                                            data['description'][index],
                                                                            style: TextStyle(fontSize: Get.width / 30, fontWeight: FontWeight.w600, fontFamily: font_bold, color: textwhiteColor),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                          ],
                                                        )
                                                      : Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            // const SizedBox(height:20,),
                                                            const SizedBox(height: 10),
                                                            Row(
                                                              children: [
                                                                Container(
                                                                  // color: Colors.yellow,
                                                                  constraints: BoxConstraints(
                                                                    maxWidth: Get.width / 1.9,
                                                                    // minWidth: Get.width / 1.9,
                                                                  ),
                                                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                                                  child: Text(data['title'].toString(), style: TextStyle(fontFamily: font_bold, fontSize: 18)),
                                                                ),
                                                                Container(
                                                                  decoration: BoxDecoration(
                                                                    // gradient: LinearGradient(
                                                                    //     colors: [
                                                                    //       Color(0xffE8BA46),
                                                                    //       Color(0xffFF7888),
                                                                    //     ],
                                                                    //     begin: Alignment.centerLeft,
                                                                    //     end: Alignment.centerRight
                                                                    // ),
                                                                    borderRadius: BorderRadius.circular(40),
                                                                  ),
                                                                  // padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
                                                                  child: Text(
                                                                    "(${data['duration'].toString()} Days)",
                                                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 30, color: textblackColor),
                                                                  ),
                                                                ),
                                                                Spacer(),
                                                                Icon(Icons.keyboard_arrow_down, color: textblackColor, size: 26),
                                                              ],
                                                            ),
                                                            const SizedBox(height: 5),
                                                            Row(
                                                              children: [
                                                                // const SizedBox(width: 10,),
                                                                // Icon(Icons.access_time,size: 15,),
                                                                // const SizedBox(width: 10),
                                                                // Text( "${data['duration'].toString()} Days",style: TextStyle(fontWeight: FontWeight.w600,fontSize: Get.width/30),),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                ),

                                                // if(data['has_installment'].toString() == "1")
                                                //   Positioned(
                                                //     left: 20,
                                                //     child: Container(
                                                //
                                                //       padding: EdgeInsets.all(10),
                                                //       decoration: BoxDecoration(
                                                //         color: Colors.white,
                                                //         borderRadius: BorderRadius.circular(3),
                                                //         boxShadow: [BoxShadow(color: primaryColor.withValues(alpha: 0.2),spreadRadius: 2)],
                                                //       ),
                                                //
                                                //       child: Row(
                                                //         mainAxisSize: MainAxisSize.min,
                                                //         children: [
                                                //           Icon(Icons.payment,color: primaryColor,size: 15,),
                                                //           const SizedBox(width: 10,),
                                                //           Text("EMI Plan",style: TextStyle(fontFamily: font_regular,fontSize: Get.width/32,color: primaryColor,fontWeight: FontWeight.w600),)
                                                //         ],
                                                //       ),
                                                //     ),
                                                //   ),
                                                if (controller.selectedIndex == index)
                                                  Positioned(
                                                    right: 40,
                                                    top: 0,
                                                    child: Container(
                                                      decoration: BoxDecoration(color: textwhiteColor, shape: BoxShape.circle),
                                                      // child: Icon(Icons.check_circle_rounded,color: primaryColor,size: 30,),
                                                      child: Image.asset('assets/icons/tick.png', width: 30, fit: BoxFit.cover),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),

                                const SizedBox(height: 150),
                              ],
                            ),
                          ),

                          if (controller.packagesList.isNotEmpty)
                            Positioned(
                              left: 15,
                              right: 15,
                              bottom: 15,
                              child: GestureDetector(
                                onTap: () {
                                  if (controller.selectedIndex == null) {
                                    // toast_info("Select a package ");
                                    showInfo('Info', 'Select a plan');
                                  }
                                  // else if(controller.packagesList[controller.selectedIndex!]['has_installment'].toString() == "1"){
                                  //
                                  //   if(controller.selectedEmi == null){
                                  //     toast_info("Select a EMI Installment Option");
                                  //   }
                                  //   else{
                                  //     Get.to(() => emi_items_(
                                  //       selectedPackageID: controller.packagesList[controller.selectedIndex!]['id'].toString(),
                                  //       selectedInstallmentID: controller.packagesList[controller.selectedIndex!]['installments'][controller.selectedEmi!]['id'].toString(),)
                                  //     );
                                  //   }
                                  //
                                  // }
                                  else {
                                    // print("Course Data :${controller.packagesList[controller.selectedIndex!]['course_id'].toString()}");
                                    // print("Plan Data :${controller.packagesList[controller.selectedIndex!]}");
                                    Get.to(() => checkout(data: [controller.packagesList[controller.selectedIndex!]], alldata: [controller.packagesList[controller.selectedIndex!]]));
                                    // controller.get_create_order(
                                    //   controller.packagesList[controller.selectedIndex!]['payable_amount'].toString() == 'null'
                                    //       ? controller.packagesList[controller.selectedIndex!]['actual_amount'].toString()
                                    //       : controller.packagesList[controller.selectedIndex!]['payable_amount'].toString(),
                                    //   controller.packagesList[controller.selectedIndex!]['user_phone'].toString(),
                                    //   controller.packagesList[controller.selectedIndex!]['user_email'].toString(),
                                    //   controller.packagesList[controller.selectedIndex!]['description'].toString(),
                                    //   controller.packagesList[controller.selectedIndex!]['razorpay_api_key'].toString(),
                                    //   controller.packagesList[controller.selectedIndex!]['id'].toString(),
                                    // );
                                    // controller.createOrder(
                                    //     controller.packagesList[controller.selectedIndex!]['phone'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['email'].toString(),
                                    //     "",
                                    //     // controller.packagesList[controller.selectedIndex!]['features'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['payable_amount'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['razorpay_api_key'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['razorpay_api_secret_key'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['id'].toString(),
                                    //     controller.packagesList[controller.selectedIndex!]['course_id'].toString(),
                                    //     "0","",""
                                    // );
                                  }
                                },
                                child: Container(
                                  height: 60,
                                  width: Get.width * .4,
                                  margin: const EdgeInsets.only(right: 15, left: 15),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [primaryColor, primaryColor], begin: Alignment.centerLeft, end: Alignment.centerRight),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 30),
                                  // child: controller.isOrderCreating
                                  child: controller.createorderloading
                                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                      : Text(
                                          "Proceed",
                                          style: TextStyle(fontWeight: FontWeight.bold, color: textwhiteColor, fontSize: Get.width / 27),
                                        ),
                                ),
                              ),
                            ),
                        ],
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
