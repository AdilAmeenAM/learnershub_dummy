import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../components/constants.dart';


class Feedcontroller extends GetxController{


  // List feeddata = [];
  List feeddata = [
    {
      "feed": [
        {
          "id": "5",
          "title": "Achieve Your Best Self",
          "content": "Explore lessons that inspire, empower, and guide you to success.",
          "feed_category_id": "5",
          "course_id": "0",
          "image": "assets/temp/feed1.png",
          "is_liked": 1,
          "likes": 51
        },
      ],
      "stories": [
        // {
        //   "id": "1",
        //   "title": "Story 1",
        //   "course_id": "0",
        //   "date": "0000-00-00",
        //   "image": "assets/temp/shorts1.png",
        //   "status": "1"
        // },
        // {
        //   "id": "2",
        //   "title": "Story 2",
        //   "course_id": "0",
        //   "date": "0000-00-00",
        //   "image": "assets/temp/shorts2.png",
        //   "status": "1"
        // },
        {
          "id": "26",
          "title": appName,
          "thumbnail": "assets/temp/shorts1.png",
          "uploaded_video": "",
          "description": null,
          "author": null,
          "video_url": "https://trogon.info/demo/demovideos/learnershub/shorts1.mp4"
        },
        {
          "id": "27",
          "title": appName,
          "thumbnail": "assets/temp/shorts2.png",
          "uploaded_video": "",
          "description": null,
          "author": null,
          "video_url": "https://trogon.info/demo/demovideos/learnershub/shorts2.mp4"
        },
      ]
    }
  ];
  bool isloading = true;


  get_feed()async{
    isloading = true;
    // var data = await ApiBasehandler.feeds();
    //   // feeddata = data['data'];
    //   feeddata = [data['data']];
      isloading = false;
      update();
  }

  String result = '';

  like_feed(feed_id)async{
    print("called-------------");

    // updateLoading = true;

    // var data = await ApiBasehandler.like_feed(feed_id);
    //
    // result = data[0]['status'].toString();
    // if(data['status'].toString() == "1"){
    //   // GetStorage().write('course_id', cid.toString());
    //   // toast_success('Course Updated Successfully');
    //   // Get.offAll(()=>dashboard());
    // }


    // updateLoading = false;
    update();

  }



  @override
  void onInit() {
    super.onInit();
    get_feed();
  }


}