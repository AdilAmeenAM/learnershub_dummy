import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';
import 'CustomMp4Player/Controller/VideoPlayerGetXController.dart';
import 'CustomMp4Player/CustomMp4Player.dart';

class player_page extends StatefulWidget{
  Map data;
  String video_url;
  player_page({super.key, required this.data,required this.video_url});

  @override
  State<player_page> createState() => _player_page();
}


class _player_page extends State<player_page>{

  // Videocontroller controller  = Get.put(Videocontroller());

  @override
  void dispose() {
    super.dispose();
    // preventScreenshotOff();
  }

  @override
  void initState() {


    // addListenerPreventScreenshot();
    //
    // preventScreenshotOn();

    super.initState();
  }

  Duration getDurationFromString(String time) {
    final parts = time.split(':');

    if (parts.length != 3) {
      log("Exception Invalid format, expected HH:MM:SS");
    }

    final hours = int.parse(parts[0]);
    final minutes = int.parse(parts[1]);
    final seconds = int.parse(parts[2]);

    return Duration(
      hours: hours,
      minutes: minutes,
      seconds: seconds,
    );
  }


  VideoPlayerGetXController controller = Get.put(VideoPlayerGetXController());


  @override
  Widget build(BuildContext context) {
    return GetBuilder<VideoPlayerGetXController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: textwhiteColor,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              AppBar(
                surfaceTintColor: textwhiteColor,
                backgroundColor: textwhiteColor,
                automaticallyImplyLeading: true,
              ),


              // Container(
              //   child: PodVideoPlayer(
              //     alwaysShowProgressBar: true,
              //     controller: controller.podcontroller,
              //     matchFrameAspectRatioToVideo: false,
              //     matchVideoAspectRatioToFrame: true,
              //     videoThumbnail: const DecorationImage(opacity: 0.4, image: AssetImage('assets/logo/logo_transp.png')
              //     ),
              //   ),
              // ),


              CustomMp4Player(data: widget.data, video_url: widget.video_url,),


              // const SizedBox(height: 25,),
              //
              //
              // Container(
              //   width: Get.width,
              //   padding: const EdgeInsets.symmetric(horizontal: 15),
              //   child: Text(widget.data['title'].toString(),style: TextStyle(color: textblackColor,fontWeight: FontWeight.w500,fontSize: Get.width/22),),
              // ),
              // const SizedBox(height: 10,),
              // Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 15),
              //   child: Text("${widget.data['sub_title']}  | ${widget.data['duration']}",style: TextStyle(color: textblackColor,fontWeight: FontWeight.w500,fontSize: Get.width/30),),
              // ),

              const SizedBox(height: 15,),




              Container(
                child: Row(
                  children: [
                    // Expanded(
                    //   child: GestureDetector(
                    //     onTap: () {
                    //       if(widget.data['is_downloadable'].toString() == "1"){
                    //
                    //         toast_info("Coming Soon...");
                    //
                    //         // if(controller.selectedFile!['download_link'].toString().isNotEmpty){
                    //         //   controller.startDownload(controller.selectedFile!['link'].toString(), widget.data['title'].toString());
                    //         // } else {
                    //         //   toast_info("Not Available Fot This Quality , Select Another Quality");
                    //         // }
                    //
                    //       }
                    //       else{
                    //         toast_info("Not Available Now");
                    //       }
                    //     },
                    //     child: Container(
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(6),
                    //         color: textwhiteColor,
                    //         boxShadow: [
                    //           BoxShadow(color: textblackColor.withOpacity(0.09), blurRadius: 3, spreadRadius: 2
                    //           )
                    //         ],
                    //       ),
                    //       padding:const  EdgeInsets.symmetric(horizontal: 15,vertical: 09),
                    //       margin: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                    //       child: Row(
                    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //         children: [
                    //
                    //           controller.downloadProgress == 0
                    //           ? Image.asset('assets/icons/download_vid.png', width: Get.width / 12)
                    //           : CircularStepProgressIndicator(
                    //             totalSteps: 100,
                    //             currentStep: controller.downloadProgress.toInt(),
                    //             stepSize: 4,
                    //             width: Get.width/12,
                    //             height: Get.width/12,
                    //             selectedColor: primaryColor,
                    //             unselectedColor: Colors.grey,
                    //           ),
                    //           Text(  controller.downloadProgress == 0 ? "Download" : "${controller.downloadProgress.toString().substring(0,3)}%", style: TextStyle(fontSize: Get.width / 30, fontWeight: FontWeight.w500)),
                    //           const SizedBox(width: 10),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),


                    // Expanded(
                    //   child: GestureDetector(
                    //     onTap: () {
                    //       controller.playerController.pause();
                    //       launchURL(
                    //           'https://wa.me/${widget.data['contact_number'].toString()}?text=${Uri.encodeComponent('I have a doubt in : ${widget.data['title']}')}'
                    //       );
                    //     },
                    //     child: Container(
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(6),
                    //         color: textwhiteColor,
                    //         boxShadow: [
                    //           BoxShadow(
                    //               color: textblackColor.withOpacity(0.09),
                    //               blurRadius: 3,
                    //               spreadRadius: 2
                    //           )
                    //         ],
                    //       ),
                    //       padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 9),
                    //       margin: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),  // Adjust width to match design
                    //       child: Row(
                    //         children: [
                    //           Image.asset('assets/icons/whatsapp_vid.png', width: Get.width / 12),
                    //           const SizedBox(width: 10),
                    //           Text("Doubts", style: TextStyle(fontSize: Get.width / 30, fontWeight: FontWeight.w500)),
                    //           const SizedBox(width: 10),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // Add more containers as needed
                  ],
                ),
              ),


            ],
          ),





        );
      }
    );
  }





}
