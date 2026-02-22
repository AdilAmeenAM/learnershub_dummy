import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:learnershub/views/dashboard/player/CustomMp4Player/widgets/PlayerControllers.dart';
import 'package:video_player/video_player.dart';


import '../../../../components/constants.dart';
import 'Controller/VideoPlayerGetXController.dart';

class FullscreenPlayer extends StatefulWidget {
  @override
  State<FullscreenPlayer> createState() => _FullscreenPlayer();
  const FullscreenPlayer({Key? key}) : super(key: key);

}


class _FullscreenPlayer extends State<FullscreenPlayer>{

  VideoPlayerGetXController controller = Get.put(VideoPlayerGetXController());

  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    super.initState();
  }

  @override
  void dispose() {

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,overlays: [SystemUiOverlay.top,SystemUiOverlay.bottom]);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {



    return GetBuilder<VideoPlayerGetXController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Container(
            alignment: Alignment.center,
              child:  controller.videoFiles.isEmpty
                  ? AspectRatio(aspectRatio : 16/9,child: Container(color: textblackColor,child: Center(child: Text("No Video Found....",style: TextStyle(color: textwhiteColor),),),))
                    : controller.playerController.value.isInitialized
                      ? AspectRatio(
                            aspectRatio: controller.playerController.value.aspectRatio,
                            child: Stack(
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    controller.startShowTimer();
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    alignment: Alignment.center,
                                    child: AspectRatio(
                                      aspectRatio: controller.playerController.value.aspectRatio,
                                      child: VideoPlayer(controller.playerController),
                                    ),
                                  ),
                                ),
                                if(controller.showControl)
                                  Positioned(
                                      top: 0,
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: AnimatedOpacity(
                                        opacity: controller.showControl ? 1.0 : 0.0,
                                        duration: const Duration(milliseconds: 300),
                                        child: GestureDetector(
                                            onTap: (){
                                              controller.showControl = false;
                                              controller.update();
                                            },
                                            child: PlayerControllers(isFullScreen: true)),
                                      )
                                  ),
                              ],
                            ),
                          )
                        : AspectRatio(aspectRatio: 16/9,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset("assets/logo/logo_transp.png",width: Get.width/2,),
                                Container(color: Colors.black54,child: const Center(child: CircularProgressIndicator(strokeWidth: 2,color: Colors.red,))),
                              ],
                            )
                          )

          )
        );
      }
    );
  }
}

