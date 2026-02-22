import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnershub/views/dashboard/player/CustomMp4Player/widgets/PlayerControllers.dart';
import 'package:learnershub/views/dashboard/player/CustomMp4Player/widgets/PlayerErrorWidget.dart';
import 'package:video_player/video_player.dart';

import '../../../../components/constants.dart';
import 'Controller/VideoPlayerGetXController.dart';

class CustomMp4Player extends StatefulWidget {
  CustomMp4Player({super.key, required this.data, required this.video_url});
  Map data;
  String video_url;
  @override
  State<CustomMp4Player> createState() => _CustomMp4PlayerState();
}

class _CustomMp4PlayerState extends State<CustomMp4Player> {
  VideoPlayerGetXController controller = Get.put(VideoPlayerGetXController());

  @override
  void initState() {
    controller.videoFiles = [{}];
    controller.videoData = widget.data;

    if (controller.videoFiles.isNotEmpty) {
      controller.selectedFile = controller.videoFiles[0];
      // controller.playerController = VideoPlayerController.networkUrl(Uri.parse('https://trogon.info/demo/demovideos/learnershub/accounting_basics.mp4'))
      controller.playerController =
          VideoPlayerController.networkUrl(
              Uri.parse(widget.video_url.toString()),
            )
            ..initialize()
                .then((_) {
                  setState(() {
                    if (widget.data['user_progress'].toString().isNotEmpty &&
                        widget.data['user_progress'].toString() != "null") {
                      controller.playerController.seekTo(
                        getDurationFromString(
                          widget.data['user_progress'].toString(),
                        ),
                      );
                    }
                    controller.playerController.play();
                    controller.startShowTimer();
                  });
                })
                .catchError((error) {
                  controller.isVideoError = true;
                  controller.update();
                });

      controller.playerController.addListener(() => controller.onPlayerEvent());
    }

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

    return Duration(hours: hours, minutes: minutes, seconds: seconds);
  }

  @override
  void dispose() {
    if (controller.playerController.value.position
            .toString()
            .split('.')
            .first !=
        "0:00:00") {
      controller.save_video_progress(
        widget.data['id'].toString(),
        controller.playerController.value.duration.toString().split('.').first,
        controller.playerController.value.position.toString().split('.').first,
      );
    }

    controller.playerController.removeListener(
      () => controller.onPlayerEvent(),
    );
    controller.playerController.dispose();
    controller.isVideoError = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VideoPlayerGetXController>(
      builder: (controller) {
        return Container(
          child: controller.videoFiles.isEmpty
              ? AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: textblackColor,
                    child: Center(
                      child: Text(
                        "No Video Found....",
                        style: TextStyle(color: textwhiteColor),
                      ),
                    ),
                  ),
                )
              : controller.playerController.value.isInitialized
              ? AspectRatio(
                  aspectRatio: controller.playerController.value.aspectRatio,
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.startShowTimer();
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          alignment: Alignment.center,
                          child: AspectRatio(
                            aspectRatio:
                                controller.playerController.value.aspectRatio,
                            child: VideoPlayer(controller.playerController),
                          ),
                        ),
                      ),
                      if (controller.showControl)
                        Positioned(
                          top: 0,
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: AnimatedOpacity(
                            opacity: controller.showControl ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 300),
                            child: GestureDetector(
                              onTap: () {
                                controller.showControl = false;
                                controller.update();
                              },
                              child: PlayerControllers(isFullScreen: false),
                            ),
                          ),
                        ),
                    ],
                  ),
                )
              : controller.isVideoError
              ? const PlayerErrorWidget()
              : AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/logo/logo.png", width: Get.width / 2),
                      Container(
                        color: Colors.black54,
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.red,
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
