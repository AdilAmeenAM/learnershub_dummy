import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/constants.dart';
import '../player/CustomMp4Player/CustomMp4Player.dart';



class video_page extends StatefulWidget {
  String video_url;
  video_page({super.key,required this.video_url});

  @override
  State<video_page> createState() => _video_pageState();
}

class _video_pageState extends State<video_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: Get.width,
        height: Get.height,
        color: textwhiteColor,
        child: Column(
          children: [


            Container(
              child: AppBar(
                backgroundColor: appbarwhiteColor,
                surfaceTintColor: appbarwhiteColor,
                centerTitle: true,
                title: Text("",style: TextStyle(fontFamily: font_regular,fontSize: Get.width/23),),
              ),
            ),


            CustomMp4Player(data: {}, video_url: widget.video_url,),

            // Container(
            //   child: Image.asset('assets/temp/vid_title_sec.png'),
            // ),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: textwhiteColor,
                boxShadow: [
                  BoxShadow(color: textblackColor.withOpacity(0.05),spreadRadius: 5,blurRadius:5 )
                ]
              ),
              child: ListTile(
                title: Text("Chartered Accountant",style: TextStyle(fontFamily: font_bold),),
                subtitle: Text("The Chartered Accountancy course is a professional qualification that equips students with advanced expertise in accounting, auditing, taxation, and financial management. "),

              ),
            ),

            Expanded(
              child: Container(
                child:
                // controller.islessonfilesloading ?
                // Container()
                // :
                SingleChildScrollView(
                  child: Column(
                    children: [


                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.only(top: 10),
                          shrinkWrap: true,
                          // itemCount: controller.lesson_filedata.length,
                          itemCount: 4,
                          itemBuilder: (BuildContext context, int index) {
                            // Map data = controller.lesson_filedata[index];
                            return GestureDetector(
                              onTap: (){

                                // setState(() {
                                //   controller.islessonfileloading = true;
                                //   controller.sel_video_index = index;
                                // });

                                // Future.delayed(Duration(milliseconds: 50), () {
                                //   // setState(() {
                                //   //   controller.islessonfileloading = false;
                                //   // });
                                // });

                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                margin: EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: textblackColor.withOpacity(0.07)),
                                  color: textwhiteColor,
                                  boxShadow: [
                                    // BoxShadow(
                                    //   color: Colors.black.withOpacity(0.1), // Shadow color
                                    //   spreadRadius: 1, // How much the shadow spreads
                                    //   blurRadius: 10,  // Softness of the shadow
                                    //   offset: Offset(0, 5), // Moves shadow only downward
                                    // ),
                                  ],
                                ),
                                child: Row(
                                  children: [

                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: Image.asset(
                                            'assets/img/placeholder_banner.webp',
                                            fit: BoxFit.cover,width: Get.width / 4.5,height: Get.width / 6.0,
                                          ),
                                        ),
                                    SizedBox(width: 10,),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [

                                          Container(
                                            width: Get.width,
                                            // color: Colors.yellow,
                                            child: Text("Video ${index+1}",style: TextStyle(color: textblackColor,fontWeight: FontWeight.w600,fontSize: Get.width/30),maxLines: 2,),
                                            // child: Text(data['title'].toString(),style: TextStyle(color: textblackColor,fontWeight: FontWeight.w600,fontSize: Get.width/25),maxLines: 2,),
                                          ),
                                          SizedBox(height: 7,),
                                          Container(
                                            width: Get.width,
                                            // color: Colors.yellow,
                                            child: Row(
                                              children: [
                                                Icon(CupertinoIcons.time,size: 18,color: textblackColor.withOpacity(0.5),),
                                                Text(' 02:04',style: TextStyle(color: textblackColor,fontSize: Get.width/30,fontFamily: font_regular),maxLines: 2,),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Container(
                                      margin: EdgeInsets.only(left: 10),
                                      padding: EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        color: textwhiteColor,
                                        borderRadius: BorderRadius.circular(1000),
                                        border: Border.all(color: textblackColor.withOpacity(0.1),width: 3)
                                      ),
                                      child: Icon(Icons.play_arrow,color: textblackColor,size: Get.width/20,),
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
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
