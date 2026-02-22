import 'package:learnershub/components/constants.dart';
import 'package:learnershub/viewmodels/common_controller.dart';
import 'package:learnershub/views/common_widgets/common_widgets.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => StartState();
}

class StartState extends State<SplashScreen> {

  CommonController controller = Get.put(CommonController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.get_appversion();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: textwhiteColor,
      body: Container(
        color: primaryColor,
        child: Stack(
          children: [
            AppBar(
              toolbarHeight: 0,
              backgroundColor: appbarblackColor,
              surfaceTintColor: appbarblackColor,
            ),


            Container(
              height: Get.height,
              width: Get.width,
              decoration: BoxDecoration(
                color: primaryColor,
              ),
              child: Center(
                  child: Stack(
                    children: [


                      Positioned(
                          top: 0,bottom: 0,
                          left: 0,
                          right: 0,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                child: ShowUp(
                                  delay: 1000,
                                  child: Image.asset("assets/logo/logo_transp.png",width: Get.width/3,),
                                ),
                              ),
                            ],
                          )
                      ),



                      Positioned(
                          bottom: Get.height/15,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              Container(
                                child: ShowUp(
                                  delay: 1000,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('Powered by',style: TextStyle(fontFamily: font_regular,fontSize: Get.width/33,fontStyle: FontStyle.italic,color: textwhiteColor.withValues(alpha: 0.5)),),
                                      SizedBox(width: 10,),
                                      Text('$appfullName',style: TextStyle(fontFamily: font_bold,fontSize: Get.width/33,color: secondaryColor),),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                      ),

                    ],
                  )
              ),
            ),


          ],
        ),
      ),
    );
  }


}