import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../components/constants.dart';
import '../../../components/utils.dart';
import '../../../viewmodels/account_controller.dart';

class edit_profile extends StatefulWidget {
  @override
  _edit_profile_state createState() => _edit_profile_state();
}

class _edit_profile_state extends State<edit_profile> {
  AccountController controller = Get.put(AccountController());

  @override
  void initState() {
    super.initState();
    controller.getAccountData('edit');
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AccountController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Container(
                padding: const EdgeInsets.only(left: 20),
                color: Colors.transparent,
                child: Icon(Icons.arrow_back_ios, color: textblackColor),
              ),
            ),
            title: Text(
              "My Profile",
              style: TextStyle(color: textblackColor, fontFamily: 'poppins_regular', fontWeight: FontWeight.w600, fontSize: Get.width / 22),
            ),
            centerTitle: true,
            backgroundColor: appbarwhiteColor,
            surfaceTintColor: appbarwhiteColor,
            elevation: 0,
          ),

          body: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Container(
              width: Get.width,
              height: Get.height,

              decoration: const BoxDecoration(color: Colors.white),

              child:
                  // controller.isLoading
                  //     ? loader()
                  //     :
                  SizedBox(
                    height: Get.height,
                    width: Get.width,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 125,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        left: 0,
                                        child: Container(
                                          child:
                                              // controller.isLoading
                                              //     ? Column(
                                              //         children: [
                                              //           SizedBox(
                                              //             width: Get.width/3.5, height: Get.width/3.5,
                                              //             child: ClipRRect(borderRadius: BorderRadius.circular(1000), child: LinearProgressIndicator(color: textblackColor.withOpacity(0.05),),),
                                              //           ),
                                              //           const SizedBox(height: 10,),
                                              //           SizedBox(
                                              //             width: Get.width/3, height: 20,
                                              //             child: ClipRRect(borderRadius: BorderRadius.circular(1000), child: LinearProgressIndicator(color: textblackColor.withOpacity(0.05),),),
                                              //           ),
                                              //         ],
                                              //       )
                                              //     :
                                              Column(
                                                children: [
                                                  // GestureDetector(
                                                  //   onTap: () {
                                                  //     controller.pick_options(context);
                                                  //   },
                                                  //   child: Container(
                                                  //     color: Colors.transparent,
                                                  //     child: Stack(
                                                  //       children: [
                                                  //         Container(
                                                  //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(1000)),
                                                  //           width: Get.width / 4.5,
                                                  //           height: Get.width / 4.5,
                                                  //           child: ClipRRect(
                                                  //             borderRadius: BorderRadius.circular(1000),
                                                  //             child:
                                                  //             // controller.imageFile == null
                                                  //             //     ? Image.network(
                                                  //             //         controller.accountData['user_data']['user_image'].toString(),
                                                  //             //         fit: BoxFit.cover,
                                                  //             //         width: Get.width / 7,
                                                  //             //         errorBuilder: (a, b, c) {
                                                  //             //           return Image.asset('assets/temp_images/user_thumb.png', width: Get.width / 4.5, height: Get.width / 4.5, fit: BoxFit.cover);
                                                  //             //         },
                                                  //             //       )
                                                  //             //     :
                                                  //             Image.file(controller.imageFile!, fit: BoxFit.cover, height: Get.width / 4.5, width: Get.width / 4.5),
                                                  //           ),
                                                  //         ),
                                                  //
                                                  //         Positioned(
                                                  //           bottom: 0,
                                                  //           right: 0,
                                                  //           child: Container(
                                                  //             height: 35,
                                                  //             width: 35,
                                                  //             decoration: BoxDecoration(
                                                  //               color: Colors.white,
                                                  //               borderRadius: const BorderRadius.all(Radius.circular(100)),
                                                  //               border: Border.all(color: primaryColor, width: 0.5),
                                                  //             ),
                                                  //             padding: const EdgeInsets.all(5),
                                                  //             child: Padding(
                                                  //               padding: const EdgeInsets.all(3.0),
                                                  //               child: Image.asset('assets/icons/camera.png', width: 15, height: 15, color: primaryColor.withOpacity(.7)),
                                                  //             ),
                                                  //           ),
                                                  //         ),
                                                  //       ],
                                                  //     ),
                                                  //   ),
                                                  // ),

                                                  const SizedBox(height: 10),
                                                ],
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 15),

                                // name
                                Column(
                                  children: [
                                    Container(
                                      width: Get.width / 1.2,
                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Enter your Name',
                                        style: TextStyle(fontSize: Get.width / 30, color: Colors.black45, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    SizedBox(
                                      width: Get.width / 1.2,
                                      child: TextField(
                                        style: const TextStyle(fontSize: 15.0, height: 1.5, color: Colors.black),
                                        controller: controller.namecontroller,
                                        decoration: InputDecoration(
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          hintStyle: TextStyle(color: textblackColor.withOpacity(.4), fontFamily: "poppins_regular"),
                                          hintText: "Name",
                                          fillColor: Colors.white,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: Get.height / 30),
                                  ],
                                ),

                                //phone
                                Column(
                                  children: [
                                    Container(
                                      width: Get.width / 1.2,
                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Enter your Phone Number',
                                        style: TextStyle(fontSize: Get.width / 30, color: Colors.black45, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    Container(
                                      decoration: const BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                                      ),
                                      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width / 12, right: MediaQuery.of(context).size.width / 12, top: 5),
                                      width: MediaQuery.of(context).size.width,
                                      child: IntlPhoneField(
                                        controller: controller.phonecontroller,
                                        style: const TextStyle(fontSize: 16, color: Colors.black54),
                                        decoration: InputDecoration(
                                          fillColor: Colors.white,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 15),
                                          filled: true,
                                          focusedBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.black54, width: 0.3),
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                          ),
                                          enabledBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.black54, width: 0.3),
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                          ),
                                          border: const OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.black54, width: 0.1),
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                          ),
                                          errorBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.red, width: 0.5),
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                          ),
                                          focusedErrorBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.red, width: 0.5),
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                          ),
                                          hintText: "Mobile Number",
                                          hintStyle: TextStyle(color: textblackColor.withOpacity(.4), fontFamily: "poppins_regular"),
                                        ),
                                        initialCountryCode: 'IN',
                                        onCountryChanged: (countryCode) {
                                          controller.countrycode = countryCode.dialCode.toString();
                                          controller.update();
                                        },
                                        // onChanged:
                                      ),
                                    ),
                                    SizedBox(height: Get.height / 50),
                                  ],
                                ),

                                // email
                                Column(
                                  children: [
                                    Container(
                                      width: Get.width / 1.2,
                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Enter your Email',
                                        style: TextStyle(fontSize: Get.width / 30, color: Colors.black45, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    SizedBox(
                                      width: Get.width / 1.2,
                                      child: TextField(
                                        style: const TextStyle(fontSize: 15.0, height: 1.5, color: Colors.black),
                                        controller: controller.emailcontroller,
                                        onChanged: (text) {
                                          controller.errorMessage = text.isEmail ? "" : "Invalid email format";
                                          controller.update();
                                        },
                                        keyboardType: TextInputType.emailAddress,
                                        decoration: InputDecoration(
                                          errorText: controller.errorMessage.isEmpty ? null : controller.errorMessage,
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: Colors.red.withOpacity(.5), width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          hintStyle: TextStyle(color: textblackColor.withOpacity(.4), fontFamily: "poppins_regular"),
                                          hintText: "eg: johndoe@gmail.com",
                                          fillColor: Colors.white,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: Get.height / 30),
                                  ],
                                ),

                                // dob
                                Column(
                                  children: [
                                    Container(
                                      width: Get.width / 1.2,
                                      padding: const EdgeInsets.symmetric(horizontal: 5),
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'Enter Your Date of Birth',
                                        style: TextStyle(fontSize: Get.width / 30, color: Colors.black45, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    SizedBox(
                                      width: Get.width / 1.2,
                                      child: TextField(
                                        style: const TextStyle(fontSize: 15.0, height: 1.5, color: Colors.black),
                                        readOnly: true,
                                        controller: controller.dobcontroller,
                                        onTap: () async {
                                          DateTime? selectdate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(1900), lastDate: DateTime.now());
                                          setState(() {
                                            if (selectdate != null) {
                                              controller.dobcontroller.text = DateFormat('dd-MM-yyyy').format(selectdate);
                                            }
                                          });
                                        },
                                        decoration: InputDecoration(
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: Colors.black26, width: 0.5),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          hintStyle: TextStyle(color: textblackColor.withOpacity(.4), fontFamily: "poppins_regular"),
                                          hintText: "Date of Birth",
                                          fillColor: Colors.white,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: Get.height / 30),
                                  ],
                                ),

                                // // address
                                // Column(
                                //   children: [
                                //     Container(
                                //         width: Get.width/1.2,
                                //         padding: const EdgeInsets.symmetric(horizontal: 5),
                                //         margin: const EdgeInsets.only(bottom: 10),
                                //         child: Text('Enter your Address',style: TextStyle(fontSize: Get.width/30,color: Colors.black45,fontWeight: FontWeight.w600),)
                                //     ),
                                //     SizedBox(
                                //       width: Get.width/1.2,
                                //       child: TextField(
                                //         style: const TextStyle(fontSize: 15.0, height: 1.5, color: Colors.black),
                                //         minLines: 4,
                                //         maxLines: 5,
                                //         controller: controller.addresscontroller,
                                //         decoration: InputDecoration(
                                //           focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.black26,width: 0.5), borderRadius: BorderRadius.circular(10.0),),
                                //           enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.black26,width: 0.5), borderRadius: BorderRadius.circular(10.0),),
                                //           filled: true,
                                //           hintStyle: TextStyle(color: textblackColor.withOpacity(.4),fontFamily: "poppins_regular"),
                                //           hintText: "Enter your Address",
                                //           fillColor: Colors.white,
                                //           contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 20),
                                //         ),
                                //       ),
                                //     ),
                                //     SizedBox(height: Get.height/30,),
                                //   ],
                                // ),

                                //
                                // if(controller.showAllInEditProfile)
                                // Column(
                                //   children: [
                                //
                                //     // gender
                                //     Column(
                                //       children: [
                                //
                                //         Container(
                                //             width: Get.width/1.2,
                                //             padding: const EdgeInsets.symmetric(horizontal: 5),
                                //             margin: const EdgeInsets.only(bottom: 10),
                                //             child: Text('Select your Gender',style: TextStyle(fontSize: Get.width/30,color: Colors.black45,fontWeight: FontWeight.w600),)),
                                //         Container(
                                //           width: Get.width/1.2,
                                //           padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                                //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: textblackColor.withOpacity(0.2),width: 1), color: textwhiteColor,),
                                //           child: DropdownButtonHideUnderline(
                                //             child: DropdownButton<String>(
                                //               isExpanded: true,
                                //               icon: const Icon(CupertinoIcons.chevron_down,color: Colors.black,),
                                //               iconSize: 20,
                                //               dropdownColor: Colors.white,
                                //               value: controller.selectedGender,
                                //               padding: const EdgeInsets.symmetric(horizontal: 8),
                                //               style: TextStyle( color: Colors.black54, fontSize: Get.width/25,),
                                //               hint: const Text("Select your Gender", style: TextStyle(color: Colors.black38)),
                                //               onChanged: (newValue) async {
                                //                 controller.selectedGender = newValue;
                                //                 controller.update();
                                //               },
                                //               items: controller.genderList.map((item) {
                                //                 return DropdownMenuItem<String>(
                                //                   value: item['title'].toString(),
                                //                   child: SizedBox(
                                //                     child: Text(item['title'].toString(), style: TextStyle( color: Colors.black, fontSize: Get.width/25,), maxLines: 2, overflow: TextOverflow.ellipsis),
                                //                   ),
                                //                 );
                                //               }).toList(),
                                //             ),
                                //           ),
                                //         ),
                                //         SizedBox(height: Get.height/30,),
                                //       ],
                                //     ),
                                //
                                //     // quali
                                //     Column(
                                //       children: [
                                //         Container(
                                //             width: Get.width/1.2,
                                //             padding: const EdgeInsets.symmetric(horizontal: 5),
                                //             margin: const EdgeInsets.only(bottom: 10),
                                //             child: Text('Select your Qualification',style: TextStyle(fontSize: Get.width/30,color: Colors.black45,fontWeight: FontWeight.w600),)),
                                //         Container(
                                //           width: Get.width/1.2,
                                //           padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                                //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: textblackColor.withOpacity(0.2),width: 1), color: textwhiteColor,),
                                //           child: DropdownButtonHideUnderline(
                                //             child: DropdownButton<String>(
                                //               isExpanded: true,
                                //               icon: const Icon(CupertinoIcons.chevron_down,color: Colors.black,),
                                //               iconSize: 20,
                                //               dropdownColor: Colors.white,
                                //               value: controller.selectedQualification,
                                //               padding: const EdgeInsets.symmetric(horizontal: 8),
                                //               style: TextStyle( color: Colors.black54, fontSize: Get.width/25,),
                                //               hint: const Text("Select your Qualification", style: TextStyle(color: Colors.black38)),
                                //               onChanged: (newValue) async {
                                //                 controller.selectedQualification = newValue;
                                //                 controller.update();
                                //               },
                                //               items: controller.qualifications.map((item) {
                                //                 return DropdownMenuItem<String>(
                                //                   value: item['id'].toString(),
                                //                   child: SizedBox(
                                //                     child: Text("${item['title']}", style: TextStyle( color: Colors.black, fontSize: Get.width/25,), maxLines: 2, overflow: TextOverflow.ellipsis),
                                //                   ),
                                //                 );
                                //               }).toList(),
                                //             ),
                                //           ),
                                //         ),
                                //         SizedBox(height: Get.height/30,),
                                //       ],
                                //     ),
                                //
                                //     // occup
                                //     Column(
                                //       children: [
                                //         Container(
                                //             width: Get.width/1.2,
                                //             padding: const EdgeInsets.symmetric(horizontal: 5),
                                //             margin: const EdgeInsets.only(bottom: 10),
                                //             child: Text('Occupation Status',style: TextStyle(fontSize: Get.width/30,color: Colors.black45,fontWeight: FontWeight.w600),)),
                                //         Container(
                                //           width: Get.width/1.2,
                                //           padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                                //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: textblackColor.withOpacity(0.2),width: 1), color: textwhiteColor,),
                                //           child: DropdownButtonHideUnderline(
                                //             child: DropdownButton<String>(
                                //               isExpanded: true,
                                //               icon: const Icon(CupertinoIcons.chevron_down,color: Colors.black,),
                                //               iconSize: 20,
                                //               dropdownColor: Colors.white,
                                //               value: controller.selectedOccupation,
                                //               padding: const EdgeInsets.symmetric(horizontal: 8),
                                //               style: TextStyle( color: Colors.black54, fontSize: Get.width/25,),
                                //               hint: const Text("Occupation Status", style: TextStyle(color: Colors.black38)),
                                //               onChanged: (newValue) async {
                                //                 controller.selectedOccupation = newValue;
                                //                 controller.update();
                                //               },
                                //               items: controller.occupation.map((item) {
                                //                 return DropdownMenuItem<String>(
                                //                   value: item.toString(),
                                //                   child: SizedBox(
                                //                     child: Text(item.toString(), style: TextStyle( color: Colors.black, fontSize: Get.width/25,), maxLines: 2, overflow: TextOverflow.ellipsis),
                                //                   ),
                                //                 );
                                //               }).toList(),
                                //             ),
                                //           ),
                                //         ),
                                //         SizedBox(height: Get.height/30,),
                                //       ],
                                //     ),
                                //
                                //   ],
                                // ),
                                const SizedBox(height: 20),

                                // cust_elevatedbutton(
                                //   width: Get.width / 1.2,
                                //   onPressed: () {
                                //     controller.editProfile();
                                //   },
                                //   borderRadius: BorderRadius.circular(10),
                                //   height: 60,
                                //   gradient: LinearGradient(colors: [primaryColor, primaryColor.withOpacity(.4)], begin: Alignment.centerLeft, end: Alignment.centerRight),
                                //   child: controller.isupdateLoading
                                //       ? Center(
                                //           child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: textwhiteColor, strokeWidth: 2)),
                                //         )
                                //       : Text(
                                //           "Save Changes",
                                //           textAlign: TextAlign.center,
                                //           style: TextStyle(color: textwhiteColor, fontFamily: "poppins_regular", fontWeight: FontWeight.w600),
                                //         ),
                                // ),
                                GestureDetector(
                                  onTap: (){
                                    //controller.editProfile();
                                    showInfo('Info', 'Not available ');
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: primaryColor,
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    width: Get.width,
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.all(15),
                                    margin: EdgeInsets.symmetric(horizontal: 25),
                                    child:
                                    // createorderLoading ?
                                    // Container(
                                    //   height: 23,
                                    //   width: 23,
                                    //   margin: EdgeInsets.all(2),
                                    //   child: CircularProgressIndicator(color: textwhiteColor,),
                                    // )
                                    //     :
                                    Text("Save Changes",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: Get.width/24),),
                                  ),
                                ),
                                //
                                // const SizedBox(height: 25,),
                                //
                                // GestureDetector(
                                //   onTap: (){
                                //     controller.showAllInEditProfile = controller.showAllInEditProfile == true ? false : true;
                                //     controller.update();
                                //   },
                                //   child: Container(
                                //     color: Colors.transparent,
                                //     padding: const EdgeInsets.symmetric(horizontal: 20),
                                //     child: Row(
                                //       crossAxisAlignment: CrossAxisAlignment.center,
                                //       mainAxisAlignment: MainAxisAlignment.center,
                                //       children: [
                                //         Text(controller.showAllInEditProfile ? "View Less" : "View Other Options" ,style: TextStyle(color: textblackColor,fontWeight: FontWeight.w600),),
                                //         const SizedBox(width: 10,),
                                //         Icon(controller.showAllInEditProfile ? CupertinoIcons.chevron_up : CupertinoIcons.chevron_down,size: 20,)
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                SizedBox(height: Get.height / 06),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
            ),
          ),
        );
      },
    );
  }
}
