import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';

class support_page extends StatefulWidget {
  const support_page({super.key});

  @override
  State<support_page> createState() => _support_pageState();
}

class _support_pageState extends State<support_page> {
  // AccountController controller = Get.put(AccountController());

  @override
  void initState() {
    // controller.call_userdata("support");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          height: Get.height,
          width: Get.width,
          decoration: BoxDecoration(color: Colors.white),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                AppBar(
                  backgroundColor: const Color(0xff00ffffff),
                  surfaceTintColor: const Color(0xff00ffffff),
                  automaticallyImplyLeading: true,
                  title: Text(
                    'Support',
                    style: TextStyle(fontWeight: FontWeight.w600, overflow: TextOverflow.ellipsis, fontSize: Get.width / 22, color: textblackColor),
                    maxLines: 2,
                    textAlign: TextAlign.start,
                  ),
                  centerTitle: true,
                  leading:  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Image.asset('assets/icons/back.png', width: Get.width / 15),
                    ),
                  ),
                ),

                SizedBox(height: Get.height * .05),

                // Container(
                //   padding: EdgeInsets.all(12),
                //   // margin: EdgeInsets.only(bottom: 10),
                //   margin: EdgeInsets.symmetric(horizontal: 15),
                //   decoration: BoxDecoration(
                //       // color: Color(0xFFEEEEEE),
                //       // color: Color(0xFFB5AFAF),
                //       border: Border.all(width: 1, color: Colors.black12),
                //       borderRadius: BorderRadius.circular(10)),
                //   child: Row(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Container(
                //         child: Image.asset(
                //           "assets/icons/faq.png",
                //           height: Get.width / 11,
                //           width: Get.width / 11,
                //         ),
                //       ),
                //       const SizedBox(
                //         width: 65,
                //       ),
                //       Column(
                //         // crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Center(
                //               child: Text(
                //             'FAQs',
                //             style: TextStyle(
                //                 fontSize: Get.width / 24,
                //                 fontFamily: font_medium),
                //           )),
                //           const SizedBox(
                //             height: 5,
                //           ),
                //           Text(
                //             'Discover App Information',
                //             style: TextStyle(
                //                 fontSize: Get.width / 32,
                //                 fontFamily: font_medium,
                //                 color: Colors.black.withOpacity(0.4)),
                //           ),
                //         ],
                //       )
                //     ],
                //   ),
                // ),
                SizedBox(height: Get.height * .05),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    // direction: Axis.horizontal,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            launchURL("tel:${'9946801100'}");
                          },
                          child: Card(
                            color: textwhiteColor,
                            surfaceTintColor: textwhiteColor,
                            elevation: 3,
                            child: Container(
                              padding: EdgeInsets.all(12),
                              // margin: EdgeInsets.only(bottom: 10),
                              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                              decoration: BoxDecoration(
                                // color: Color(0xFFEEEEEE),
                                // color: Color(0xFFB5AFAF),
                                //   border: Border.all(width: 1,color: Colors.black12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(child: Icon(Icons.phone, size: 30)),
                                  // const SizedBox(width: 65,),
                                  const SizedBox(height: 10),

                                  Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Center(
                                        child: Text(
                                          'Call Us',
                                          style: TextStyle(fontSize: Get.width / 24, fontFamily: font_light),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        'Talk to Our Expert',
                                        style: TextStyle(fontSize: Get.width / 32, fontFamily: font_light, color: Colors.black.withOpacity(0.4)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: Get.width * .02),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // launchURL("https://api.whatsapp.com/send/?phone=${controller.accountData['user_phone'].toString()}");
                            launchURL("https://api.whatsapp.com/send/?phone=${'9946801100'}");
                          },
                          child: Card(
                            color: textwhiteColor,
                            surfaceTintColor: textwhiteColor,
                            elevation: 3,
                            child: Container(
                              padding: EdgeInsets.all(12),
                              // margin: EdgeInsets.only(bottom: 10),
                              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                              decoration: BoxDecoration(
                                // color: Color(0xFFEEEEEE),
                                // color: Color(0xFFB5AFAF),
                                //   border: Border.all(width: 1,color: Colors.black12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    child: Image.asset("assets/icons/chat.webp", height: Get.width / 14, width: Get.width / 14),
                                  ),
                                  // const SizedBox(width: 65,),
                                  const SizedBox(height: 10),
                                  Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Center(
                                        child: Text(
                                          'Chat with Us',
                                          style: TextStyle(fontSize: Get.width / 24, fontFamily: font_light),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        'Chat to Our Expert',
                                        style: TextStyle(fontSize: Get.width / 32, fontFamily: font_light, color: Colors.black.withOpacity(0.4)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // SizedBox(height: Get.height*.05,),
                //
                // Container(
                //   width: Get.width/1.1,
                //   margin: EdgeInsets.only(left: 15),
                //   // height: 100,
                //   child: TextField(
                //     keyboardType: TextInputType.url,
                //     textCapitalization: TextCapitalization.sentences,
                //     style: TextStyle(
                //         fontSize: Get.width/22,
                //         height: 1.5,
                //         color: Colors.black
                //     ),
                //     // controller: controller.previousdescriptionclr,
                //     maxLines: 5,
                //     decoration: InputDecoration(
                //       focusedBorder: OutlineInputBorder(
                //         borderSide: BorderSide(color: primaryColor,width: 0.3),
                //           borderRadius: BorderRadius.circular(10.0),
                //           // borderSide: BorderSide.none
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderSide: BorderSide(color: primaryColor,width: 0.3),
                //           borderRadius: BorderRadius.circular(10.0),
                //           // borderSide: BorderSide.none
                //       ),
                //       filled: true,
                //       hintStyle: TextStyle(color: Colors.black38, fontSize: Get.width/24, fontFamily: font_rethik_medium,fontWeight: FontWeight.w400),
                //       hintText: "Write your message",
                //       fillColor: textblackopacityColor,
                //       contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 20),
                //       // prefixIcon: Icon(Icons.account_circle),
                //     ),
                //   ),
                // ),
                //
                // SizedBox(height: Get.height*.1,),
                //
                // GestureDetector(
                //   onTap: (){
                //
                //
                //   },
                //   child: Container(
                //     width: Get.width,
                //     margin: EdgeInsets.symmetric(horizontal: 15),
                //     decoration: BoxDecoration(
                //         color: secondaryblueColor,
                //         borderRadius: BorderRadius.circular(10)
                //     ),
                //     alignment: Alignment.center,
                //     padding: EdgeInsets.all(20),
                //     child:
                //     // controller.isEmailLoading ?
                //     // Container(
                //     //   height: 25,
                //     //   width: 25,
                //     //   child: CircularProgressIndicator(color: textwhiteColor,),
                //     // )
                //     //     :
                //     Text('Submit',style: TextStyle(fontSize: Get.width/23,color: textwhiteColor,fontWeight: FontWeight.w600),),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
    // return GetBuilder<AccountController>(builder: (controller) {
    //
    // });
  }
}
