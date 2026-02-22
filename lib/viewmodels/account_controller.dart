import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../components/utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/cupertino.dart';


enum Gender {
  Male,
  Female
}

class AccountController extends GetxController {

  // --------------------------------------------------------------

  var accountData;
  var isLoading = false;
  void  getAccountData(from) async {
    isLoading = true;
    // var data = await ApiBasehandler.account();
    // accountData = data["data"];
    if (from.toString() == 'edit') {
      // namecontroller.text = accountData['user_data']['user_name'].toString();
      // phonecontroller.text = accountData['user_data']['user_phone'].toString();
      // emailcontroller.text = accountData['user_data']['user_email'].toString();
      // dobcontroller.text = accountData['user_data']['dob'].toString();
    }
    isLoading = false;
    update();
  }

  // Edit Profile



  void pick_options(BuildContext context) {
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return CupertinoAlertDialog(

            title: const Padding(
              padding:  EdgeInsets.all(5.0),
              child:  Text("Choose an option",style: TextStyle(fontFamily: 'poppins_regular')),
            ),

            content: Container(
              padding: const EdgeInsets.only(top: 30, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      _getFromCamera();
                    },
                    child: Column(
                      children: [
                        SizedBox(width: Get.width / 15, child: Image.asset('assets/icons/cam.png'),),
                        const SizedBox(width: 10),
                        const Padding(padding: EdgeInsets.all(5.0), child: Text("Camera",style: TextStyle(fontFamily: 'poppins_regular'),),)
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      _getFromGallery();
                    },
                    child: Column(
                      children: [
                        SizedBox(width: Get.width / 15, child: Image.asset('assets/icons/gall.png'),),
                        const SizedBox(width: 10),
                        const Padding(padding: EdgeInsets.all(5.0), child: Text("Gallery",style: TextStyle(fontFamily: 'poppins_regular'),),)
                      ],
                    ),
                  ),

                ],
              ),
            ),

            actions: <Widget>[
              CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () { Navigator.pop(context);},
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Cancel",style: TextStyle(fontFamily: 'poppins_regular',color: Colors.black)),
                  )),
            ],
          );
        });
  }

  File? imageFile;
  /// Get from gallery
  _getFromGallery() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      imageFile = File(pickedFile.path);
      update();
    }
  }

  /// Get from Camera
  _getFromCamera() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      imageFile = File(pickedFile.path);
      update();

    }
  }

  TextEditingController namecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController dobcontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  Gender?selectedGender;
  String selectedGenderID = "";

  String countrycode = "91";
  String errorMessage = "";
  var isupdateLoading = false;

  void editProfile() async {
    isupdateLoading = true;
    // var data = await ApiBasehandler.edit_profile(
    //     name: namecontroller.text,
    //     code: countrycode,
    //     phone: phonecontroller.text,
    //     email: emailcontroller.text,
    //     dob: dobcontroller.text,
    //     address: addresscontroller.text,
    //     gender: selectedGenderID,
    //     filePath: image);
    // isupdateLoading = true;
    // update();
    // if (data['status'].toString() == '1') {
    //   toast_success("Profile update success");
    //   GetStorage().write('home_index', 0);
    //   Get.offAll(dashboard());
    // }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime?pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      String day = int.parse(pickedDate.day.toString()) < 10 ? "0${pickedDate.day}" : "${pickedDate.day}";
      String month = int.parse(pickedDate.month.toString()) < 10 ? "0${pickedDate.month}" : "${pickedDate.month}";
      dobcontroller.text = "$day/$month/${pickedDate.year}";
      update();
    }
  }

  File?image;
  profileImagePick() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image, allowMultiple: false);
    if (result != null) {
      PlatformFile file = result.files.first;
      image = File(file.path!);
      update();
    }
  }

  var isuserdataLoading = false;
  List userdata = [];
  call_userdata(from) async {
    isuserdataLoading = true;
    // var data = await ApiBasehandler.account();
    // userdata = [data['data']];
    //
    // if (from == "edit") {
    //   namecontroller.text = userdata[0]['user_data']['user_name'].toString();
    //   phonecontroller.text = userdata[0]['user_data']['user_phone'].toString();
    //   emailcontroller.text = userdata[0]['user_data']['user_email'].toString();
    //   // aboutController.text = userdata[0]['user_data']['about'].toString();
    //   dobcontroller.text = userdata[0]['user_data']['dob'].toString();
    //   // addresscontroller.text = userdata[0]['user_data']['address'].toString();
    //
    //   selectedGenderID = userdata[0]['user_data']['gender'].toString();
    //   selectedGender = null;
    //   if (selectedGenderID == "1") {
    //     selectedGender = Gender.Male;
    //   } else if (selectedGenderID == "2") {
    //     selectedGender = Gender.Female;
    //   }
    // }

    isuserdataLoading = false;
    update();
  }
}
