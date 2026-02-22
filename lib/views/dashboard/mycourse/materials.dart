import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';
import '../tools/pdf_viewer.dart';

class materials extends StatefulWidget {
  @override
  State<materials> createState() => _materialsState();
}

class _materialsState extends State<materials> {
  // MaterialController controller = Get.put(MaterialController());
  // Sample PDF data (In real use, fetch from the requestUrl)
  @override
  void initState() {
    // controller.getmeterials();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: textwhiteColor,
      appBar: AppBar(
        backgroundColor: textwhiteColor,
        surfaceTintColor: textwhiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Image.asset('assets/icons/back.png', width: Get.width / 15),
          ),
        ),
        title: Text(
          "Materials",
          style: TextStyle(fontFamily: font_bold, color: textblackColor, fontWeight: FontWeight.w600, fontSize: Get.width / 24),
        ),
        centerTitle: true,
      ),
      body:
          // controller.isLoading
          //     ? loader()
          //     : (controller.materials['materials'] == null ||
          //     controller.materials['materials'].isEmpty)
          //     ? Center(
          //   child: Text(
          //     'No materials available',
          //     style: TextStyle(
          //         fontSize: 16,
          //         color: Colors.black), // Ensure visibility
          //   ),
          // )
          //     :
          Container(
            color: primaryColor.withValues(alpha: 0.05),
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              // itemCount: controller.materials['materials'].length,
              itemCount: 1,
              itemBuilder: (context, index) {
                // var materialItem =
                // controller.materials['materials'][index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //       builder: (context) => pdfviewer_new(
                      //         pdf_url: materialItem['attachment']
                      //             .toString(),
                      //         title:
                      //         materialItem['title'].toString(),
                      //       )),
                      // );
                      Get.to(() => pdfviewer_new(pdf_url: 'https://trogon.info/demo/ca.pdf', title: 'Chartered Accountancy (CA)'));
                    },
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        // border: Border.all(
                        //     color: Colors.grey.withOpacity(0.3)),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 8, offset: Offset(0, 4))],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.asset('assets/icons/material.png', width: Get.width * .12),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              "Chartered Accountancy (CA)",
                              // materialItem['title'].toString(),
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: Get.width / 25, color: textblackColor, fontFamily: font_regular),
                            ),
                          ),
                          // data['free'].toString() == 'off'?Icon(Icons.lock,color: textblackColor.withOpacity(0.2),size:30,):
                          Icon(Icons.keyboard_arrow_right_outlined, color: textblackColor.withOpacity(0.7)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
    );
  }
}
