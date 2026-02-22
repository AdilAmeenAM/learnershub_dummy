import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:learnershub/components/utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

import '../FullScreenMp4Player.dart';
import 'directory_path.dart';

class VideoPlayerGetXController extends GetxController{


  var videoData;
  List videoFiles = [];

  late VideoPlayerController playerController;

  Map? selectedFile;

  bool isQualityChanging = false;
  bool showControl = true;

  late Duration progress;
  late Duration duration;

  double playbackSpeed = 1.0;
  List playbackSpeedList = [0.5,0.75,1.0,1.25,1.5,1.75,2.0];


  bool isRewinding = false;
  bool isForwarding = false;

  bool isVideoError = false;



  forward5Sec(){
    Duration? current = playerController.value.position;
    current = current + const Duration(seconds: 5);
    playerController.seekTo(current);
    playerController.play();
    startShowTimer();
    update();
  }

  rewind5Sec(){
    Duration? current = playerController.value.position;
    current = current - const Duration(seconds: 5);
    playerController.seekTo(current);
    playerController.play();
    startShowTimer();
    update();
  }

  changeVideo( data) async {
    try {
      // Assign the new video file data
      selectedFile = data;

      // Save the current position
      final Duration? currentPosition = await playerController.position;

      // Pause and dispose of the current player
      await playerController.pause();
      await playerController.dispose();

      // Indicate that the quality is changing
      isQualityChanging = true;
      update();

      // Initialize the new VideoPlayerController
      playerController = VideoPlayerController.networkUrl(Uri.parse(data['link'].toString()))
        ..addListener(() => onPlayerEvent());

      await playerController.initialize().catchError((_){
        isVideoError = true;
        update();
      });

      // Seek to the previous position if it exists
      if (currentPosition != null) {
        await playerController.seekTo(currentPosition);
      }

      // Play the video and update the UI
      await playerController.play();
      isQualityChanging = false;
      update();

    } catch (error) {
      log("Error changing video: $error");
      isQualityChanging = false;
      update();
    }
  }

  onPlayerEvent() {
    final currentPosition = playerController.value.position;
    final videoDuration = playerController.value.duration;


    if (!Get.context!.mounted) return;
    progress = playerController.value.position;
    duration = playerController.value.duration;
    update();


    if (playerController.value.isPlaying) {


      if(currentPosition == videoDuration && currentPosition.toString().split('.').first != "0:00:00"){

        save_video_progress(
          videoData['id'].toString(),
          playerController.value.duration.toString().split('.').first,
          playerController.value.position.toString().split('.').first,
        );
      }
      print("Video is playing: Duration - $videoDuration");
    } else {
      if(playerController.value.position.toString().split('.').first != "0:00:00"){
        log(videoData.toString());
        save_video_progress(
          videoData['id'].toString(),
          playerController.value.duration.toString().split('.').first,
          playerController.value.position.toString().split('.').first,
        );
      }

      print("Video is paused or stopped. Current position: ${currentPosition.toString().split('.').first}");

    }
  }

  onSliderChanged(double value) {
    var newProgress = Duration(milliseconds: value.toInt());
    playerController.seekTo(newProgress);
    progress = newProgress;
    playerController.play();
    startShowTimer();
    update();
  }

  toggleFullScreen(isFullScreen) {
    if (isFullScreen) {
      Get.back();
    } else {
      Get.to(() => FullscreenPlayer())!.then((_){

      });
    }
  }

  String formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    if (duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    } else {
      return '$minutes:$seconds';
    }
  }

  togglePlayPause() {
      if (playerController.value.isPlaying) {
        playerController.pause();
      } else {
        playerController.play();
      }
      startShowTimer();
     update();
  }

  Timer? _controlTimer;

  startShowTimer() {
    _controlTimer?.cancel();

    showControl = true;
    update();

    _controlTimer = Timer(const Duration(seconds: 3), () {
      showControl = false;
      update();
    });
  }


  bool downloading = false;
  bool fileExists = false;
  bool curr_video_downloaded =false;
  double downloadProgress = 0;
  String fileName = "";
  late String
  filePath;
  late CancelToken
  cancelToken;
  var storingPath = DirectoryPath();

  startDownload(url, fileName) async {
    print('--------------------------------------------download area start------');
    cancelToken =  CancelToken();
    print('--------------------------------------------11');
    print('--------------------------------------------22');
    var storePath = await storingPath.getPath();
    filePath = '$storePath/$fileName';
    print('---------------$filePath');
      downloading = true;
      downloadProgress = 0;
    update();

    try {
      print('---------------try area-----------------------');
      print(url.toString());
      await Dio().download(url, filePath, onReceiveProgress: (count, total) {

          downloadProgress = (count / total);
          downloadProgress = downloadProgress *100;
          update();
      }, cancelToken: cancelToken);

        downloading = false;
        fileExists = true;
        curr_video_downloaded = true;
        update();
    } catch (e) {
      print(e);
      log(e.toString());
      // toast_error('Error in Downloading');
      // toast_error();
      showError('Error',"Error in Downloading" );
      downloading = false;

    }
  }

  cancelDownload() {
      cancelToken.cancel();
      downloading = false;
      update();
  }


  Future<bool> checkFileExit(fileName) async {
    var storePath = await storingPath.getPath();
    filePath = '$storePath/$fileName';
    bool fileExistCheck =  await File(filePath).exists();
    fileExists = fileExistCheck;
    update();
    return fileExists;
  }


  bool isSavingVideoProgress = false;
  save_video_progress(lesson_id,lesson_duration,user_progress) async {
    // isSavingVideoProgress = true;
    // var data = await MyCourseApisHandler.save_video_progress_api(lesson_id, lesson_duration,user_progress);
    // log( data['status'].toString() == "1" ? "Video Progress Saved" : "Error on Saving Video Progress");
    // isSavingVideoProgress = false;
    // update();
  }
}
