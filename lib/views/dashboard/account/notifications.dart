import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../components/constants.dart';


class notifications extends StatefulWidget {

  @override
  State<notifications> createState() => _sessionsState();
}

class _sessionsState extends State<notifications> {

  // AccountController controller = Get.put(AccountController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // controller.call_notifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: textwhiteColor,
      // appBar: AppBar(
      //   backgroundColor: appbarwhiteColor,
      //   surfaceTintColor: appbarwhiteColor,
      //   leading:  GestureDetector(
      //     onTap: (){
      //       Get.back();
      //     },
      //     child: Container(
      //       decoration: BoxDecoration(
      //           color: primaryColor,
      //           borderRadius: BorderRadius.circular(100)
      //       ),
      //       margin: EdgeInsets.all(10),
      //       child: Icon(Icons.keyboard_arrow_left,color: textwhiteColor,),
      //     ),
      //   ),
      //   title: Container(
      //     child: Text("Notifications",style: TextStyle(color: textblackColor,fontWeight: FontWeight.w700,fontSize: Get.width/24),),
      //   ),
      // ),
      body: Container(
        height: Get.height,
        width: Get.width,
        color: appbarwhiteColor,
        child:

        // controller.isnotifloading ?
        // loader()
        // :
        Column(
          children: [


            // SizedBox(height: 20,),

            Container(
              // height: controller.mycoursedata["courses"].isEmpty ? Get.height / 5.35 : Get.height / 3.35,
              height: Get.height / 8.5,
              width: Get.width,
              decoration: BoxDecoration(
                // color: Colors.blue,
                // gradient: LinearGradient(colors: [Colors.transparent, Colors.transparent, textwhiteColor], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                // borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                // image: DecorationImage(image: AssetImage("assets/bg/mycourse_bg.webp"), fit: BoxFit.fitWidth),
              ),
              // padding: EdgeInsets.symmetric(horizontal: 12),
              margin: EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 5,),
                  AppBar(
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    titleSpacing: 0,
                    centerTitle: true,
                    title: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text("Notifications", style: TextStyle(fontWeight: FontWeight.w700, fontSize: Get.width / 22, color: textblackColor, fontFamily: font_bold)),
                    ),
                    // leading: IconButton(
                    //   icon: Icon(CupertinoIcons.left_chevron, color: textwhiteColor),
                    //   onPressed: () {
                    //     GetStorage().write('home_index', '0');
                    //     Get.offAll(() => dashboard());
                    //   },
                    // ),
                    leadingWidth: 50,
                    leading: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.only(left: 15),
                        margin: EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                          // boxShadow: [BoxShadow(color: textblackColor.withValues(alpha: .2), blurRadius: 1, spreadRadius: 2, offset: Offset(0, 3))],
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage('assets/icons/back.png')),
                        ),
                        // child: Image.asset('assets/icons/back.webp',width: Get.width*.05,)
                      ),
                    ),
                  ),

                ],
              ),
            ),
            Expanded(
              child:
              // controller.notifdata.isEmpty ?
              // Container(
              //   height: 200,
              //   child: Center(child: Text("No Data Found",style: TextStyle(fontFamily: font_regular,color: Colors.black,fontSize: 16),)),
              // ):
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: ListView.builder(
                  physics: ScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shrinkWrap: true,
                  itemCount: 2,
                  // itemCount: controller.notifdata.length,
                  itemBuilder: (BuildContext context, int index) {
                    // Map data = controller.notifdata[index];
                    return GestureDetector(
                      onTap: (){
                        // if(data['external_link'] != "")
                        //   {
                        //     launchURL(data['external_link'].toString());
                        //   }
                      },
                      child: Stack(
                        children: [
                          Container(
                              margin: EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: textwhiteColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: textblackColor.withOpacity(0.1)),
                                // boxShadow: [BoxShadow(
                                //   color: Colors.black.withOpacity(0.05),
                                //   blurRadius: 10,
                                //   spreadRadius: 1
                                // ),],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    // color: Colors.yellow,
                                    child: Text("New Notification",style: TextStyle(color: primaryColor,fontWeight: FontWeight.w600,fontSize: Get.width/26),),
                                    // child: Text(data['title'].toString(),style: TextStyle(color: primaryColor,fontWeight: FontWeight.w600,fontSize: Get.width/26),),
                                  ),
                                  SizedBox(height: 12,),

                                  Container(
                                    // color: Colors.yellow,
                                    child: Text("Text Notification ${index==1?'2':''}",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w400,fontSize: Get.width/28),),
                                    // child: Text(data['description'].toString(),style: TextStyle(color: Colors.black,fontWeight: FontWeight.w400,fontSize: Get.width/28),),
                                  ),

                                  SizedBox(height: 25,),

                                  Container(
                                    // color: Colors.yellow,
                                    alignment: Alignment.centerRight,
                                    child: Text(DateFormat('dd-MM-yyyy').format(DateTime.now()).toString(),style: TextStyle(color: Colors.black54,fontWeight: FontWeight.w400,fontSize: Get.width/28),),
                                    // child: Text(data['date'].toString(),style: TextStyle(color: Colors.black54,fontWeight: FontWeight.w400,fontSize: Get.width/28),),
                                  ),

                                ],
                              )
                          ),

                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

          ],
        ),
      ),
    );
    // return GetBuilder<AccountController>(
    //     builder: (controller){
    // });
  }
}
