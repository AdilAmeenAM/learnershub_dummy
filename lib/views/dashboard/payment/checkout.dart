import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../components/constants.dart';

class checkout extends StatefulWidget {
  List data,alldata;
  // String can_redeem,redeem_limit;,required this.can_redeem,required this.redeem_limit
  checkout({required this.data,required this.alldata});

  @override
  State<checkout> createState() => _lesson_introState();
}

class _lesson_introState extends State<checkout> {

  bool is_redeemed = false,coupon_applied = false,createorderLoading = false;
  int final_amount = 0,total_amount = 0;
  TextEditingController coupon_code = TextEditingController();
  List coupon_data = [];
  String? coupon_id;


  get_applycoupon()async{
    // var data = await fet_applycoupon(
    //     widget.data[0]['course_id'].toString(),
    //     widget.data[0]['id'].toString(),
    //     coupon_code.text.toString(),
    //     final_amount.toString(),
    //     is_redeemed ? widget.redeem_limit.toString() : '0'
    // );

    // setState(() {
    //   if(coupon_applied)
    //     {
    //       toast_info('Coupon code already applied..');
    //     }else{
    //     if(data[0]['valid'].toString() == "1")
    //     {
    //       coupon_data = data;
    //       coupon_applied = true;
    //       coupon_id = data[0]['coupon_id'].toString();
    //       final_amount = int.parse(data[0]['offer_price'].toString());
    //     }else{
    //       toast_warning(data[0]['message'].toString());
    //     }
    //   }
    // });

    // print(data.toString());
  }


  get_createorder()async{
    // setState(() {
    //   createorderLoading = true;
    // });
    // var data = await fet_createorder(coupon_id.toString(),(final_amount*100).toString(),widget.data[0]['id'].toString(),is_redeemed ? widget.redeem_limit.toString() : '0');
    //
    // if(data[0]['status'].toString() == '1')
    //   {
    //     Get.to(razorpay(
    //         phone: widget.data[0]['phone'].toString(),
    //         email: widget.data[0]['email'].toString(),
    //         desc: widget.data[0]['course_name'].toString(),
    //         amount: data[0]['data']['amount'].toString(),
    //         razorp_key: widget.data[0]['razorpay_api_key'].toString(),
    //         package_id: widget.data[0]['id'].toString(),
    //         order_id: data[0]['data']['id'].toString(),
    //         redeemed_amount: is_redeemed ? widget.redeem_limit.toString() : '0',
    //       course_id: widget.data[0]['course_id'].toString(),
    //     ));
    //
    //   }else{
    //   toast_error('Something went wrong');
    // }
    //
    // setState(() {
    //   createorderLoading = false;
    // });
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
      // final_amount = int.parse(widget.data[0]['payable_amount'] ?? '0');
      // total_amount = int.parse(widget.data[0]['actual_amount'] ?? '0');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              // margin: EdgeInsets.only(top: 60),
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/bg/checkout_bg.png'),
                      // opacity: 0.1,
                      fit: BoxFit.cover
                  ),
                ),
                width: Get.width,
                height: Get.height,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      AppBar(
                        backgroundColor: Color(0xff00FFFFFF),
                        surfaceTintColor: Color(0xff00FFFFFF),
                        elevation: 0,
                        iconTheme: IconThemeData(color: Colors.black),
                        automaticallyImplyLeading: true,
                        centerTitle: true,
                        title: Text("COMPLETE PAYMENT",style: TextStyle(color: Colors.black,fontSize: Get.width/22,fontWeight: FontWeight.w600),),
                      ),

                      // SizedBox(height: 20,),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: ClipRRect(
                          // borderRadius: BorderRadius.circular(10),
                          child: Image.asset('assets/logo/logo_color.png',width: Get.width/5,),
                        ),
                      ),
                      // SizedBox(height: 10,),

                      Container(
                        decoration: BoxDecoration(
                          // color: primaryColor,
                          //   image: DecorationImage(
                          //       image: AssetImage('assets/bg/practice_bg5.png'),
                          //       // opacity: 0.6,
                          //       fit: BoxFit.cover
                          //   ),
                            borderRadius: BorderRadius.circular(20)
                        ),
                        width: Get.width/1.1,
                        padding: EdgeInsets.all(15),
                        child: Column(
                          children: [

                            Container(
                              width: Get.width/1.2,
                              // color: Colors.yellow,
                              child: Text('Premium ${widget.data[0]['duration'].toString()} days package of \n${widget.data[0]['title'].toString()}',style: TextStyle(fontFamily: font_regular,fontSize: Get.width/24,fontWeight: FontWeight.w600,color: textblackColor),textAlign: TextAlign.center,),
                            ),

                            // SizedBox(height: 10,),
                            // Divider(color: textblackColor,thickness: 0.5,),
                            SizedBox(height: 25,),



                            // if(widget.can_redeem.toString() == "1")
                            //   if(widget.data[0]['can_redeem'].toString() == '1')
                              //work area
                              Container(
                                width: Get.width,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      spreadRadius: 5,
                                      blurRadius: 7,
                                      offset: Offset(0, 3), // changes position of shadow
                                    ),
                                    ]
                                  // border: Border.all(color: textblackColor,width: 0.2)
                                ),
                                child: Column(
                                  children: [

                                    SizedBox(height: 5,),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5),
                                      child: Row(
                                        children: [
                                          // const SizedBox(width: 10),
                                          Image.asset("assets/icons/selected.png",color: primaryColor, height: 15),
                                          const SizedBox(width: 10),
                                          SizedBox(
                                            // width: Get.width / 1.6,
                                            child: Text(
                                              'Selected Course ',
                                              style: TextStyle(fontSize: Get.width / 30, fontWeight: FontWeight.w600, fontFamily: font_bold,color: textwhiteColor),
                                            ),
                                          ),
                                          Spacer(),
                                          SizedBox(
                                            // width: Get.width / 1.6,
                                            child: Text(
                                              'CA',
                                              style: TextStyle(fontSize: Get.width / 30, fontWeight: FontWeight.w600, fontFamily: font_bold,color: textwhiteColor),
                                            ),
                                          ),

                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10,),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.currency_rupee,size: 18,color: Colors.black54,),
                                              Text(' Available Coins Balance'),
                                            ],
                                          ),
                                          Text(widget.alldata[0]['coin_balance'].toString(),style: TextStyle(fontWeight: FontWeight.w600,fontFamily: font_regular),),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10,),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              // Image.asset('assets/icons/coin.png',width: Get.width/25,),
                                              Icon(Icons.currency_rupee,size: 18,color: Colors.black54,),
                                              Text(' Applicable amount'),
                                            ],
                                          ),
                                          Text("₹"+widget.alldata[0]['payable_amount'].toString(),style: TextStyle(fontWeight: FontWeight.w800),),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 10,),
                                    if(widget.data[0]['amount_gst'].toString() != 'null' || widget.data[0]['amount_gst'].toString() != '')
                                      Container(
                                      padding: EdgeInsets.symmetric(horizontal: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              // Image.asset('assets/icons/coin.png',width: Get.width/25,),
                                              Icon(Icons.currency_rupee,size: 18,color: Colors.black54,),
                                              Text(' Amount with GST'),
                                            ],
                                          ),
                                          Expanded(
                                              child: Text("${widget.data[0]['amount_gst']}",textAlign: TextAlign.end,style: TextStyle(fontWeight: FontWeight.w800),)),
                                        ],
                                      ),
                                    ),


                                    if(is_redeemed)
                                      Column(
                                      children: [
                                        SizedBox(height: 10,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.check,size: 18,color: Colors.green,),
                                                  Text(' Redeemed amount',style: TextStyle(color: Colors.green),),
                                                ],
                                              ),
                                              // Text("₹"+widget.redeem_limit.toString(),style: TextStyle(fontWeight: FontWeight.w800,color: Colors.green),),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),


                                    if(coupon_applied)
                                    Column(
                                      children: [
                                        SizedBox(height: 10,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.check,size: 18,color: Colors.green,),
                                                  Text(' Coupon applied',style: TextStyle(color: Colors.green),),
                                                ],
                                              ),
                                              Text("₹"+coupon_data[0]['coupon_discount_amount'].toString(),style: TextStyle(fontWeight: FontWeight.w800,color: Colors.green),),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),

                                    // \\


                                    SizedBox(height: 5,),

                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        // border: Border.all(color: primaryColor,width: 0.5),
                                      ),
                                      // padding: EdgeInsets.only(top: 10,bottom: 15),
                                      child: Column(
                                        children: [

                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [

                                              Container(
                                                padding: EdgeInsets.only(left: 10),
                                                // child: Text("Redeem ₹"+widget.redeem_limit.toString(),style: TextStyle(fontWeight: FontWeight.w500,fontSize: Get.width/22,color: is_redeemed ? primaryColor : Colors.black38),),
                                                child: Text("Redeem Coins",style: TextStyle(fontWeight: FontWeight.w500,fontSize: Get.width/24,color: textblackColor),),
                                              ),

                                              Transform.scale(
                                                scale: 0.7,
                                                child: CupertinoSwitch(
                                                  activeColor: primaryColor,
                                                  thumbColor: coupon_applied ? textwhiteColor.withOpacity(0.7) : textwhiteColor,
                                                  value: is_redeemed,
                                                  onChanged: (v){


                                                    // if(coupon_applied)
                                                    //   {
                                                    //     toast_warning('You can only apply a coupon code or redeem coins at a time');
                                                    //   }
                                                    // else{
                                                    //
                                                    //
                                                    //   print(widget.redeem_limit.toString()+"-------1--");
                                                    //   print(final_amount.toString()+"-------2--");
                                                    //
                                                    //
                                                    //   setState(() {
                                                    //
                                                    //     if(int.parse(widget.redeem_limit.toString()) >= final_amount){
                                                    //       // toast_warning('A minimum payable amount of '+(int.parse(widget.redeem_limit.toString())+1).toString()+"  is required to redeem.");
                                                    //       toast_warning(widget.data[0]['redeem_text'].toString());
                                                    //     }
                                                    //     else if(widget.data[0]['can_redeem'].toString() == '1' && widget.can_redeem.toString() == "1") {
                                                    //       if(is_redeemed) {
                                                    //         is_redeemed = false;
                                                    //         final_amount = final_amount + int.parse(widget.redeem_limit.toString());
                                                    //       }
                                                    //       else{
                                                    //         is_redeemed = true;
                                                    //         final_amount = final_amount - int.parse(widget.redeem_limit.toString());
                                                    //       }
                                                    //
                                                    //     }else{
                                                    //       toast_warning('Not applicable');
                                                    //     }
                                                    //
                                                    //
                                                    //   });
                                                    //
                                                    //
                                                    //
                                                    // }


                                                  },
                                                ),
                                              ),

                                            ],
                                          ),

                                          SizedBox(height: 10,),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: textwhiteColor,
                                            ),
                                            // padding: EdgeInsets.symmetric(vertical: 5),
                                            child: Text(
                                              // widget.data[0]['redeem_text'].toString(),
                                             'You will save Rs.${widget.data[0]['discount'].toString()} on this purchase',
                                              style: TextStyle(fontWeight: FontWeight.w300,fontSize: Get.width/30,
                                                  color:
                                                  // widget.can_redeem.toString() == '0' || int.parse(widget.redeem_limit.toString()) >= final_amount ? Colors.orange :
                                                  Colors.green),textAlign: TextAlign.center,
                                            ),
                                          ),



                                        ],
                                      ),
                                    ),



                                    if((total_amount-final_amount) > 0)
                                      Column(
                                      children: [
                                        SizedBox(height: 10,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5,vertical: 15),
                                          child: Text(' You will save '+"₹"+(total_amount-final_amount).toString()+" on this purchase",style: TextStyle(fontWeight: FontWeight.w500,color: Colors.green),),
                                        ),
                                      ],
                                    ),


                                    SizedBox(height: 15,),


                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text("Total Payable",style: TextStyle(fontFamily: '',fontSize: Get.width/24,fontWeight: FontWeight.w500),),
                                          ),
                                          Container(
                                            // child: Text("₹$final_amount/-",style: TextStyle(fontFamily: '',fontSize: Get.width/15,fontWeight: FontWeight.w700),),
                                            child: Text("₹${widget.data[0]['payable_amount'].toString()}/-",style: TextStyle(fontFamily: '',fontSize: Get.width/15,fontWeight: FontWeight.w700),),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 10,),
                                  ],
                                ),
                              ),


                            SizedBox(height: 30,),


                            coupon_applied ?
                            Container(
                              decoration: BoxDecoration(
                                color: textwhiteColor,
                                borderRadius: BorderRadius.circular(10)
                              ),
                              padding: EdgeInsets.all(17),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,color: Colors.green,size: 18,),
                                  SizedBox(width: 5,),
                                  Container(
                                    child: Text(coupon_data[0]['message'].toString(),style: TextStyle(fontSize: Get.width/29,color: Colors.green),),
                                  ),
                                ],
                              ),
                            )
                            :
                            Container(
                              width: Get.width,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                Expanded(
                                  child: Container(
                                    // height: 40,
                                    child: TextField(
                                      readOnly: is_redeemed ? true : false,
                                      style: TextStyle(
                                          fontSize: 15.0,
                                          height: 1.5,
                                          color: Colors.black
                                      ),
                                      controller: coupon_code,
                                      decoration: InputDecoration(
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.black38,width: 0.5),
                                          borderRadius: BorderRadius.horizontal(left: Radius.circular(10.0)),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.black38,width: 0.5),
                                          borderRadius: BorderRadius.horizontal(left: Radius.circular(10.0)),
                                        ),
                                        filled: true,
                                        hintStyle: TextStyle(color: const Color(0xFFA1A3AB),fontFamily: "poppins_regular"),
                                        hintText: "Enter Coupon Code",
                                        fillColor: Colors.white,
                                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 20),
                                        // prefixIcon: Icon(Icons.account_circle),
                                      ),
                                    ),
                                  ),
                                ),

                                 GestureDetector(
                                   onTap: (){
                                     // if(is_redeemed)
                                     //   {
                                     //     toast_warning('You can only apply a coupon code or redeem coins at a time');
                                     //   }else{
                                     //   get_applycoupon();
                                     // }
                                   },
                                   child:  Container(
                                     decoration: BoxDecoration(
                                       color: is_redeemed ? primaryColor.withOpacity(0.3) : primaryColor,
                                       borderRadius: BorderRadius.horizontal(right: Radius.circular(10.0)),
                                     ),
                                     padding: EdgeInsets.all(14),
                                     child: Text("Apply",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700),),
                                   ),
                                 ),

                                ],
                              ),
                            ),


                            // if(coupon_data.isNotEmpty)
                            //   if(coupon_data[0]['valid'].toString() == "1")
                            //      Container(
                            //       child: Column(
                            //         children: [
                            //           SizedBox(height: 20,),
                            //           Text(coupon_data[0]['message'].toString(),style: TextStyle(color: coinliteColor),),
                            //           Text("You saved "+coupon_data[0]['discount_applied'].toString()+"% of total amount ₹"+coupon_data[0]['price'].toString(),style: TextStyle(color: coinliteColor),),
                            //           SizedBox(height: 20,),
                            //         ],
                            //       ),
                            //     ),


                            SizedBox(height: 20,),


                            SizedBox(height: 15,),

                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      // Container(
                      //   child: Text("Secure Payments by Razorpay",style: TextStyle(color: secondaryColor,fontStyle: FontStyle.italic,fontSize: Get.width/30),),
                      // ),
                      SizedBox(height: 30,),

                      // Wrap(
                      //   alignment: WrapAlignment.center,
                      //   crossAxisAlignment: WrapCrossAlignment.center,
                      //   children: [
                      //     Theme(
                      //       data: Theme.of(context).copyWith(
                      //         unselectedWidgetColor: secondaryColor,
                      //       ),
                      //       child: Checkbox(
                      //           value: false,
                      //           onChanged: (v){}
                      //       ),
                      //     ),
                      //     Container(
                      //       child: Text("By clicking 'Buy Now' you are agree to our Terms and Conditions",style: TextStyle(color: secondaryColor,fontSize: Get.width/40),textAlign: TextAlign.center,),
                      //     ),
                      //   ],
                      // ),

                    ],
                  ),
                )
            ),

            Positioned(
              left: 0,right: 0,bottom: 10,
              child:  GestureDetector(
                onTap: (){
                  get_createorder();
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
                  child: createorderLoading ?
                  Container(
                    height: 23,
                    width: 23,
                    margin: EdgeInsets.all(2),
                    child: CircularProgressIndicator(color: textwhiteColor,),
                  )
                      :
                  Text("Proceed to payment",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: Get.width/24),),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
