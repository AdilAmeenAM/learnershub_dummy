import 'dart:async';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class Homecontroller extends GetxController{


  final CarouselSliderController carouselcontroller = CarouselSliderController();
  final CarouselSliderController carouselcontroller2 = CarouselSliderController();
  final GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();
  int carouselindex = 0,carouselindex2 = 0;

  bool iscoursedetailsLoad = false;
  // List coursedetails = [];
  List coursedetails = [{
    "course": {
      "id": "1",
      "title": "Digital Marketing",
      "status": "active",
      "course_type": "",
      "duration": "12",
      "price": "8500",
      "offer_price": "10000",
      "discount": 5000,
      "discount_percentage": 30,
      "is_free_course": "0",
      "is_recomended_course": "0",
      "is_upcoming_course": "1",
      "short_description": "It typically includes fictional options strategies, market analysis, strike prices, expiration dates, and profit/loss scenarios. This content helps developers and designers structure layouts, test features, and refine user interfaces before integrating real trading data.",
      "description": "<p>This course offers comprehensive practice through full-length mock tests, sectional quizzes, and topic-wise assessments, all modeled on the latest exam pattern. With 3 months of unlimited access, candidates can test their preparation</p>",
      "category_id": "1",
      "thumbnail": "assets/temp_images/course_details.png",
      "course_icon": "https://project.trogon.info/edmerit/file/?item=dXBsb2Fkcy9jb3Vyc2UvMjAyNTA0LzE3NDQzNTMwMzRfZTMzZTI2YzkyYmMwNGViZGQxYzcucG5n&expiry=1744445921",
      "video_url": "",
      "type": "y",
      "what_you_learn": [
        {
          "icon": "assets/temp_images/include1.png",
          "title": "Foundation (Demo)",
          "desc": "25 Sections",
          "free": "on"
        },
        {
          "icon": "assets/temp_images/include2.png",
          "title": "Basics",
          "desc": "40",
          "free": "off"
        },
        {
          "icon": "assets/temp_images/include3.png",
          "title": "Introduction to CA",
          "desc": "30",
          "free": "off"
        },
      ],
      "features": [
        "Full-Length Mock Tests",
        "Sectional & Topic-Wise Tests",
        "Instant Result & Analysis",
        "PDF Explanations",
        "Based on Latest Syllabus",
        "Multi-language (if applicable)",
      ],
      "benefits": [
        "Learn by Practice",
        "Real Exam Experience",
        "Improve Speed & Accuracy",
        "Get Exam-Ready with Timed Practice",
      ],
      "course_progress": 0,
      "average_rating": "4.5",
      "totle_reviews": "176",
      "total_students": "280",
      "enrolments": 1
    },
    "subjects": [
      {
        "id": "3",
        "title": "Forex Market Analysis",
        "course_id": "1",
        "thumbnail": "",
        "icon": "assets/temp_images/sub1.png",
        "free": "off"
      },
      {
        "id": "8",
        "title": "Trading Strategies",
        "course_id": "1",
        "thumbnail": "",
        "icon": "assets/temp_images/sub2.png",
        "free": "on"
      }
    ],
    "teachers": [
      {
        "id": "9",
        "name": "Tro Instructor",
        "phone": "6238975936",
        "image": "https://project.trogon.info/edmerit/file/?item=dXBsb2Fkcy9pbnN0cnVjdG9yLzIwMjUwNC8xNzQ0MzY3MjQ1X2NmOTcxODQyZTI4ODA1MDJkNDdhLnBuZw%3D%3D&expiry=1744445921",
        "experience": "4 years"
      },
      {
        "id": "9",
        "name": "Arjun Thomas",
        "phone": "6238975936",
        "image": "https://project.trogon.info/edmerit/file/?item=dXBsb2Fkcy9pbnN0cnVjdG9yLzIwMjUwNC8xNzQ0MzY3MjQ1X2NmOTcxODQyZTI4ODA1MDJkNDdhLnBuZw%3D%3D&expiry=1744445921",
        "experience": "4 years"
      },
    ],
    "is_enrolled": 1,
    "packages": [
      {
        "id": "2",
        "is_purchased": 0,
        "title": "Full Package",
        "course_id": "1",
        "actual_amount": 8900,
        "discount": "Rs:600 OFF",
        "price_text": "₹8900/60 days",
        "discounted_amount": "600",
        "is_free": "1",
        "package_type": "",
        "remarks": "",
        "offline": "0",
        "description": [
          "Downloading Available",
          "Certificate of completion",
          "Live Classes"
        ],
        "duration": "6 Months",
        "razorpay_api_key": "rzp_live_XZbbxvXMMM6fI6",
        "razorpay_api_secret_key": "QAojWVgwkI6GjHxL77rEaKgj"
      },
      {
        "id": "3",
        "is_purchased": 0,
        "title": "Medium Package",
        "course_id": "1",
        "actual_amount": 6000,
        "discount": "Rs:1500 OFF",
        "price_text": "₹6000/30 days",
        "discounted_amount": "1500",
        "is_free": "1",
        "package_type": "",
        "remarks": "",
        "offline": "0",
        "description": [
          "Download available"
        ],
        "duration": "30",
        "razorpay_api_key": "rzp_live_XZbbxvXMMM6fI6",
        "razorpay_api_secret_key": "QAojWVgwkI6GjHxL77rEaKgj"
      }
    ],
    "testimonials": [
      {
        "id": "1",
        "title": "Ananya P",
        "feedback": "The lessons are explained so clearly that even tough topics like Financial Accounting feel easy. ",
      },
      {
        "id": "2",
        "title": "Wade Warren",
        "feedback": "The lessons are explained so clearly that even tough topics like Financial Accounting feel easy. ",
      },
    ],
    "call_us": "8943849298",
    "whatsapp": "8943849298"
  }];

  // int selectedProgramId = -1;
  int selectedProgramId = 1;

  List get filteredCourseData {
    // First, filter the courses by selectedProgramId
    final filteredCourses = homedata[0]['courses']
        .where((program) => int.parse(program['id'].toString()) == selectedProgramId)
        .toList();

    // If a course is found, return its course_types, otherwise return empty list
    if (filteredCourses.isNotEmpty) {
      return filteredCourses[0]['course_types'] ?? [];
    }

    return [];
  }

  // List homedata = [],
  List homedata = [
    {
      "userdata": {
        "user_id": "6",
        "user_name": "Hisham",
        "user_phone": "9946801100",
        "role_id": "2",
        "device_id": "UP1A.231005.007",
        "status": "1",
        "course_id": "5",
        "course_name": "Basic Level",
        "auth_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3MzE0MDM2NjIsImp0aSI6IlFlN2xVRVFFVWxyWW5KYUl6MXJ5aG9VbDBLeHNGNmVJdnZDZ2IwSEhES3c9IiwiaXNzIjoiVFJPR09OX1BST0pFQ1RTIiwibmJmIjoxNzMxNDAzNjYyLCJleHAiOjE3MzUwMDM2NjIsImRhdGEiOnsidXNlcl9pZCI6IjYiLCJ1c2VyX25hbWUiOiJUZXN0IERldmVsb3BlciBOZXciLCJ1c2VyX3Bob25lIjoiOTk0NjgwMTEwMCIsInJvbGVfaWQiOiIyIiwiZGV2aWNlX2lkIjoiVVAxQS4yMzEwMDUuMDA3Iiwic3RhdHVzIjoiMSIsImNvdXJzZV9pZCI6IjUiLCJjb3Vyc2VfbmFtZSI6IkJhc2ljIExldmVsIn19.DIQSpbnNhuE_TJ04FXhvR8zs18KEd1QT7kAmCAWcqt8",
        "user_email": "",
        "user_image": "https://project.trogon.info/british_academy/file/?item=dXBsb2Fkcy91c2Vycy8yMDI0MDcvMTcyMTYzMzUxOF9iZWM4ZGIwM2NhOGVmN2Y2YWIwYS5qcGc%3D&expiry=1731403662",
        "dob": "1970-01-01",
        "privacy_policy": "https://project.trogon.info/british_academy/privacypolicy.html",
        "video_link": ""
      },
      "banner": [
        {
          "id": "8",
          "title": "Banner ",
          // "image": "assets/temp_images/banner.png"
        },
        {
          "id": "9",
          "title": "Banner ",
          // "image": "assets/temp_images/banner.png"
        },
      ],
      "courses": [
        {
          "id": "1",
          "title": "CA",
          "course_types": [
            {
              "id": "1",
              "title": "CA Final",
              "category": "CA",
              "thumbnail": "assets/temp/course_1.png",
            },
            {
              "id": "2",
              "category": "CA",
              "title": "CA Intermediate",
              "thumbnail": "assets/temp/course_2.png",
            },
          ],
        },
        {
          "id": "2",
          "title": "CMA",
          "course_types": [
            {
              "id": "1",
              "title": "CMA Final",
              "category": "CMA",
              "thumbnail": "assets/temp/course_3.png",
            },
            {
              "id": "2",
              "title": "CMA Intermediate",
              "category": "CMA",
              "thumbnail": "assets/temp/course_4.png",
            },
            {
              "id": "3",
              "title": "CA Final",
              "category": "CMA",
              "thumbnail": "assets/temp/course_1.png",
            },
          ],
        },
        {
          "id": "3",
          "title": "Enrolled Agent",
          "course_types": [
            {
              "id": "1",
              "title": "CA Final",
              "category": "Enrolled Agent",
              "thumbnail": "assets/temp/course_1.png",
            },
            {
              "id": "2",
              "title": "CA Intermediate",
              "category": "Enrolled Agent",
              "thumbnail": "assets/temp/course_2.png",
            },
        ],
        },
      ],
      "testimonials": [
        {
          "id": "1",
          "title": "Ananya P",
          "feedback": "The lessons are explained so clearly that even tough topics like Financial Accounting feel easy. ",
        },
        {
          "id": "2",
          "title": "Wade Warren",
          "feedback": "The lessons are explained so clearly that even tough topics like Financial Accounting feel easy. ",
        },
      ],
      "demo_videos": [
        {
          "id": "1",
          "title": "Accounting Basics",
          "image": "assets/temp/demo_video1.png",
          "video_url": "https://trogon.info/demo/demovideos/learnershub/accounting_basics.mp4",
        },
        {
          "id": "2",
          "title": "Partnership Accounts",
          "image": "assets/temp/demo_video2.webp",
          "video_url": "https://trogon.info/demo/demovideos/learnershub/partnership_accounts.mp4",
        },
        {
          "id": "3",
          "title": "Direct Tax",
          "image": "assets/temp/demo_video3.webp",
          "video_url": "https://trogon.info/demo/demovideos/learnershub/direct_tax.mp4",
        },

      ],
      "call_us": "8606017527",
      "whatsapp": "8606017527",
      "add_intro": 0,
      "is_approved": 1,
    }
  ];
  bool isloading = true;

  @override
  void onInit() {
    super.onInit();
    // get_homedata();
  }


}