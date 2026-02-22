import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:learnershub/views/dashboard/account/edit_profile.dart';
import 'package:learnershub/views/dashboard/account/feedback_pg.dart';
import 'package:learnershub/views/dashboard/account/support.dart';
import 'package:share_plus/share_plus.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';
import '../dashboard.dart';

class account extends StatefulWidget {
  @override
  State<account> createState() => _accountState();
}

class _accountState extends State<account> {
  // Commoncontroller controller = Get.put(Commoncontroller());
  // Reporttcontroller controller2 = Get.put(Reporttcontroller());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // controller.get_userdata();
    // controller2.get_reports();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: textwhiteColor,
      extendBodyBehindAppBar: true,
      // appBar: AppBar(
      //   // systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: primaryColor),
      //   title: Container(
      //     child: Text("Profile",style: TextStyle(color: textblackColor,fontFamily: 'poppins_bold',fontWeight: FontWeight.w700,fontSize: Get.width/22),),
      //   ),
      //   // backgroundColor: primaryColor,
      //   // surfaceTintColor: primaryColor,
      //   // backgroundColor: Color(0xffD9E9E8).withOpacity(.7),
      //   // surfaceTintColor: textwhiteColor,
      //   automaticallyImplyLeading: false,
      //   centerTitle: true,
      //   // actions: [
      //   //   IconButton(
      //   //       onPressed: (){},
      //   //       icon: Icon(Icons.settings,color: textwhiteColor,)
      //   //   ),
      //   //   SizedBox(width: 10,),
      //   // ],
      // ),
      body: SafeArea(
        top: false,
        child: Container(
          // height: Get.height,
          width: Get.width,
          color: textwhiteColor,
          child: Column(
            children: [
              // SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.only(top: 0, bottom: 20, left: 0, right: 20),
                // margin: EdgeInsets.only(bottom: Get.height / 9.9),
                decoration: BoxDecoration(
                  color: primaryColor,
                  // gradient: LinearGradient(begin: Alignment.centerLeft,end: Alignment.centerRight, colors: [primaryColor, Color(0xFF0D47A1)]),
                ),
                child: Column(
                  children: [
                    AppBar(
                      backgroundColor: Colors.transparent,
                      surfaceTintColor: Colors.transparent,
                      title: Text(
                        "Profile",
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 22, color: textwhiteColor, fontFamily: font_regular),
                      ),
                      centerTitle: true,
                      leading: GestureDetector(
                        onTap: () {
                          GetStorage().write('home_index', 0);
                          Get.offAll(() => dashboard());
                          // Get.back();
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Image.asset('assets/icons/back_profile.png', width: Get.width / 15),
                        ),
                      ),
                    ),
                    // SizedBox(height: Get.height * .07),
                  ],
                ),
              ),

              // controller.isloading ?
              // Column(
              //   children: [
              //     // Container(
              //     //   width: Get.width/3.5,
              //     //   height: Get.width/3.5,
              //     //   child: ClipRRect(
              //     //     borderRadius: BorderRadius.circular(1000),
              //     //     child: LinearProgressIndicator(color: textblackColor.withOpacity(0.05),),
              //     //   ),
              //     // ),
              //     // SizedBox(height: 10,),
              //     Container(
              //       width: Get.width/3,
              //       height: 20,
              //       child: ClipRRect(
              //         borderRadius: BorderRadius.circular(1000),
              //         child: LinearProgressIndicator(color: textblackColor.withOpacity(0.05),),
              //       ),
              //     ),
              //   ],
              // )
              //     :
              SizedBox(height: 20),
              // GestureDetector(
              //   onTap: () {
              //     // get_login();
              //     // Get.to(()=> otp(user_id: '', phone: ''));
              //     // toast_info('Something went wrong');
              //     // Get.to(()=> edit_profile())?.then((value) async{
              //     //   await Future.delayed(Duration(seconds: 1));
              //     //   controller.get_userdata();
              //     // });
              //   },
              //   child: Container(
              //     height: 35,
              //     width: Get.width/2.6,
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(30),
              //       color: textwhiteColor,
              //       gradient: LinearGradient(
              //         colors: [primaryColor,secondaryColor.withOpacity(.7),],
              //         begin: Alignment.centerLeft,
              //         end: Alignment.centerRight,
              //       ),
              //       // border: Border.all(color: buttonColor,)
              //     ),
              //     child:
              //     Row(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         Text("Edit Profile",style: TextStyle(color: textwhiteColor,fontWeight: FontWeight.w600,fontFamily: font_bold,fontSize: Get.width/30),),
              //         SizedBox(width: 10,),
              //         Icon(Icons.edit,color: textwhiteColor,size: Get.width/22,)
              //         // Image.asset('assets/icons/edit.png',width: Get.width/22,)
              //       ],
              //     ),
              //   ),
              // ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                decoration: BoxDecoration(color: Color(0xFFFFF6F0), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: textwhiteColor.withOpacity(0.15)),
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
                        child: Image.asset('assets/img/user_2.png', height: Get.width / 8),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(color: textblackColor, fontWeight: FontWeight.w600, fontSize: Get.width / 23),
                          ),
                          SizedBox(height: 4),
                          Container(
                            // color: Colors.yellow,
                            width: Get.width / 1.9,
                            child: Text(
                              'johndoe@gmail.com',
                              style: TextStyle(fontSize: Get.width / 26, color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.to(() => edit_profile());
                        },
                        child: Image.asset('assets/icons/edit_profile.png', height: Get.width / 8)),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(
                      // color: bgColor,
                      // borderRadius: BorderRadius.circular(20),
                      // boxShadow: [BoxShadow(
                      //   color: Colors.black.withOpacity(0.05),
                      //   blurRadius: 5.0,
                      // ),],
                    ),
                    width: Get.width,
                    // margin: EdgeInsets.symmetric(horizontal: 15),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        SizedBox(height: 20),

                        // GestureDetector(
                        //     onTap: (){
                        //       // Share.share(share_description.toString());
                        //     },
                        //     child: ItemCard(icon_path: "assets/icons/jobs.png", title: "Jobs")),
                        // Container(padding: EdgeInsets.symmetric(horizontal: 16), child: Divider(color: textblackColor.withValues(alpha: .1),)),
                        // GestureDetector(
                        //     onTap: (){
                        //       // Share.share(share_description.toString());
                        //     },
                        //     child: ItemCard(icon_path: "assets/icons/wallet.png", title: "Wallet")),
                        // Container(padding: EdgeInsets.symmetric(horizontal: 16), child: Divider(color: textblackColor.withValues(alpha: .1),)),
                        GestureDetector(
                          onTap: () {
                            Share.share(share_description.toString());
                          },
                          child: ItemCard(icon_path: "assets/icons/share_app.png", title: "Share App"),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Divider(color: textblackColor.withValues(alpha: .1)),
                        ),

                        GestureDetector(
                          onTap: () {
                            Get.to(() => feedback(type: '', id: ''));
                          },
                          child: ItemCard(icon_path: "assets/icons/send_feedback.png", title: "Send Feedback"),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Divider(color: textblackColor.withValues(alpha: .1)),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => support_page());
                          },
                          child: ItemCard(icon_path: "assets/icons/support.png", title: "Get Support"),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Divider(color: textblackColor.withValues(alpha: .1)),
                        ),
                        GestureDetector(
                          onTap: () {
                            showInfo('Info', 'Not available');
                            // Get.to(() => WebViewPage(url: controller.userData['privacy_policy'].toString()));
                          },
                          child: ItemCard(icon_path: "assets/icons/privacy.png", title: "Privacy Policy"),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Divider(color: textblackColor.withValues(alpha: .1)),
                        ),
                        GestureDetector(
                          onTap: () {
                            logout_confirm(context);
                          },
                          child: ItemCard(icon_path: "assets/icons/logout.png", title: "Logout"),
                        ),

                        SizedBox(height: Get.height / 7),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    // return GetBuilder<Commoncontroller>(
    //     builder: (controller){
    // });
  }

  void logout_confirm(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: const Text("Logout ?"),
          content: const Wrap(
            alignment: WrapAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20),

                  // Lottie.asset('assets/lottie/warning.json',width: Get.width/2,repeat: false),
                  Text("Are you sure you want to Logout ?"),
                  SizedBox(height: 20),
                ],
              ),
            ],
          ),
          actions: <Widget>[
            CupertinoDialogAction(
              isDefaultAction: true,
              // isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel", style: TextStyle(color: Colors.blue)),
            ),
            CupertinoDialogAction(
              textStyle: TextStyle(color: Colors.red),
              isDefaultAction: true,
              onPressed: () async {
                GetStorage().write('login_status', 'false');
                // Get.offAll(login());
              },
              child: Text("Logout"),
            ),
          ],
        );
      },
    );
  }
}

class ItemCard extends StatelessWidget {
  String icon_path, title;
  bool isLogout = false;

  ItemCard({required this.icon_path, required this.title});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      color: Colors.transparent,

      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      // margin: EdgeInsets.symmetric(horizontal: 10),
      // margin: EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Image.asset(icon_path, height: Get.width / 8, width: Get.width / 8),
          const SizedBox(width: 25),
          Expanded(
            child: Text(
              title,
              style: TextStyle(color: textblackColor, fontFamily: font_regular, fontWeight: FontWeight.w600, fontSize: Get.width / 24),
            ),
          ),
          const SizedBox(width: 20),
          Icon(CupertinoIcons.right_chevron, size: 14),
        ],
      ),
    );
  }
}
