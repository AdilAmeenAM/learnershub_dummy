import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnershub/components/constants.dart';
import 'package:learnershub/components/utils.dart';
import 'package:learnershub/viewmodels/auth_controller.dart';



class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {

  final AuthController controller = Get.put(AuthController());


  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: (){
        FocusScope.of(context).context;
      },
      child: Scaffold(
        backgroundColor: textwhiteColor,
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: BoxDecoration(
            color: textwhiteColor,
            image: DecorationImage(
              image: AssetImage("assets/bg/login_bg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [

                AppBar(
                  backgroundColor: appbarblackColor,
                  surfaceTintColor: appbarblackColor,
                  iconTheme: IconThemeData(
                      color: textwhiteColor
                  ),
                  // automaticallyImplyLeading: true,
                  // leading: Icon(Icons.keyboard_arrow_left,color: textwhiteColor,),
                ),

                SizedBox(height: Get.height/40,),

                Image.asset('assets/logo/logo_transp.png',width: Get.width/5,),

                SizedBox(height: Get.height/10,),

                Container(
                  decoration: BoxDecoration(
                    color: textwhiteColor,
                    borderRadius: BorderRadiusGeometry.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        spreadRadius: 2,
                        blurRadius: 20,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  width: Get.width/1.2,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 50,),
                      Text("Sign Up",style: TextStyle(fontFamily: font_bold,fontWeight: FontWeight.w600,fontSize: Get.width/18),),
                      SizedBox(height: 5,),
                      Text("Join us today and start learning smarter.",style: TextStyle(fontWeight: FontWeight.w400,fontSize: Get.width/30),),
                      SizedBox(height: 30,),

                      Container(
                        width: Get.width,
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(15.0),
                              border: Border.all(color: textblackColor.withOpacity(0.2),width: 0.8)
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          // width: size.width,
                          child: TextField(
                            controller: controller.nameclr,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide(color: Colors.transparent),),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide(color: Colors.transparent),),
                              contentPadding: EdgeInsets.only(left: 15.0,right: 15, top: 5, bottom: 5),
                              filled: true,
                              hintStyle: TextStyle(color: Colors.black26),
                              hintText: "Enter Full Name",
                              fillColor: Colors.transparent,
                              // prefixIcon:  GestureDetector(
                              //   onTap: (){
                              //     country_pick();
                              //   },
                              //   child: Container(
                              //     child: Row(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: [
                              //         Container(
                              //           child: Text(controller.countryFlag.toString(),style: TextStyle(fontSize: Get.width/18),),
                              //         ),
                              //         SizedBox(width: 6,),
                              //         Container(
                              //           child: Text("+"+controller.countrycode_number.toString(),style: TextStyle(fontSize: Get.width/25,fontWeight: FontWeight.w600,fontFamily: font_light),),
                              //         ),
                              //         Icon(Icons.keyboard_arrow_down),
                              //         SizedBox(width: 8,),
                              //       ],
                              //     ),
                              //   ),
                              // ),

                            ),
                          ),
                        ),
                      ),
                     SizedBox(height: 20,),

                      Container(
                        width: Get.width,
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(15.0),
                              border: Border.all(color: textblackColor.withOpacity(0.2),width: 0.8)
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          // width: size.width,
                          child: TextField(
                            controller: controller.register_phoneclr,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide(color: Colors.transparent),),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide(color: Colors.transparent),),
                              contentPadding: EdgeInsets.only(left: 15.0,right: 15, top: 5, bottom: 5),
                              filled: true,
                              hintStyle: TextStyle(color: Colors.black26),
                              hintText: "Mobile number",
                              fillColor: Colors.transparent,
                              prefixIcon:  GestureDetector(
                                onTap: (){
                                  country_pick();
                                },
                                child: Container(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        child: Text(controller.countryFlag.toString(),style: TextStyle(fontSize: Get.width/18),),
                                      ),
                                      SizedBox(width: 6,),
                                      Container(
                                        child: Text("+"+controller.countrycode_number.toString(),style: TextStyle(fontSize: Get.width/25,fontWeight: FontWeight.w600,fontFamily: font_light),),
                                      ),
                                      Icon(Icons.keyboard_arrow_down),
                                      SizedBox(width: 8,),
                                    ],
                                  ),
                                ),
                              ),

                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 40,),
                      GestureDetector(
                        onTap: (){
                          getShowMessage('Coming Soon','Info');
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadiusGeometry.circular(15)
                          ),
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Text("Sign Up",style: TextStyle(fontFamily: font_bold,fontWeight: FontWeight.w600,fontSize: Get.width/25,color: textwhiteColor),),
                        ),
                      ),
                      SizedBox(height: 20,),
                      GestureDetector(
                        onTap: (){
                          Get.back();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Color(0xffF2F8FF),
                              borderRadius: BorderRadiusGeometry.circular(15)
                          ),
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already a member ?",style: TextStyle(fontFamily: font_regular,fontWeight: FontWeight.w400,fontSize: Get.width/30,color: primaryColor),),
                              SizedBox(width: 5,),
                              Text("Sign In",style: TextStyle(fontFamily: font_bold,fontWeight: FontWeight.w600,fontSize: Get.width/30,color: secondaryColor),),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 50,),
                    ],
                  ),
                ),

                SizedBox(height: 10,),


              ],
            ),
          ),
        ),
      ),
    ));
  }



  country_pick(){
    showCountryPicker(
      context: context,
      // countryFilter: ['SA','OM','KW','BH','AE','QA'],
      countryListTheme: CountryListThemeData(
        flagSize: 25,
        backgroundColor: Colors.white,
        textStyle: TextStyle(fontSize: 16, color: Colors.blueGrey),
        bottomSheetHeight: 500, // Optional. Country list modal height
        //Optional. Sets the border radius for the bottomsheet.
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        //Optional. Styles the search field.
        inputDecoration: InputDecoration(
          labelText: 'Search',
          hintText: 'Start typing to search',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color(0xFF8C98A8).withOpacity(0.2),
            ),
          ),
        ),
      ),
      onSelect: (Country country){
        print('Select country: ${country.displayName}');
        setState(() {
          // controller.countryFlag = country.flagEmoji;
          // controller.countrycode_number = country.phoneCode;
          // controller.countrycode_text = country.flagEmoji;
        });
      },
    );
  }


}
