import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../components/utils.dart';
import '../views/dashboard/dashboard.dart';

class Plancontroller extends GetxController {


  int? selectedIndex;
  int? selectedEmi;
  int final_amount = 0;

  bool isPackagesLoading = true;
  // List packagesList = [];
  List packagesList = [
    {
      "id": "2",
      "is_purchased": 1,
      "title": "Ultimate Plan",
      "course_id": "1",
      "actual_amount": '13,200',
      "discount": "3000",
      "discounted_amount": "10,200",
      "payable_amount": "10,200",
      "amount_gst": "10,200 + 18% GST",
      "coin_balance": "110",
      "is_free": "1",
      "package_type": "",
      "remarks": "",
      "offline": "0",
      "description": [
        "Everything in Pro",
        "1-on-1 Mentor Support",
        "Live doubt clearing",
        "Interview preparation",
      ],
      "duration": "60",
      "user_email": "919946801100",
      "user_phone": "9946801100",
      "razorpay_api_key": "rzp_test_lcjbRMiZLJjM4t",
      "razorpay_api_secret_key": "izCVBWPH3lGbP0cNGK3WWUku"
    },
    {
      "id": "3",
      "is_purchased": 0,
      "title": "Base Plan",
      "course_id": "1",
      "actual_amount": '9,200',
      "discount": "700",
      "discounted_amount": "8,500",
      "payable_amount": "8,500",
      "amount_gst": "8,500 + 18% GST",
      "coin_balance": "80",
      "is_free": "1",
      "package_type": "",
      "remarks": "",
      "offline": "0",
      "description": [
        // "Everything in Pro",
        // "1-on-1 Mentor Support",
        "Live doubt clearing",
        "Interview preparation",
      ],
      "duration": "30",
      "user_email": "919946801100",
      "user_phone": "9946801100",
      "razorpay_api_key": "rzp_test_lcjbRMiZLJjM4t",
      "razorpay_api_secret_key": "izCVBWPH3lGbP0cNGK3WWUku"
    },
  ];

  getPackages(course_id) async {
    isPackagesLoading = true;
    // var data = await PaymentApis.get_packages(course_id);
    // packagesList = data['data']['packages'];
    isPackagesLoading = false;
    update();
  }

  TextEditingController couponcodetxt = TextEditingController();
  bool isapplycouponloading = false;
  List coupondata = [];
  int payable_amount = 0;

  // call_applycoupon(course_id,package_id,amount,context)async{
  //
  //   if(couponcodetxt.text.isEmpty) {
  //     toast_warning('Please enter a coupon code');
  //   }
  //
  //   else{
  //
  //     isapplycouponloading = true;
  //     update();
  //     // var data = await PaymentApiHandler.fet_applycoupon(course_id,bundle_ids,couponcodetxt.text.toString(),package_id);
  //     // var data = await PaymentApis.fet_applycoupon(course_id,package_id,couponcodetxt.text.toString(),amount);
  //     // if(data["status"].toString()=="1"){
  //     //   coupondata = [data['data']];
  //     //   if(coupondata[0]['valid'].toString() == '1')
  //     //   {
  //     //     payable_amount = int.parse(coupondata[0]['offer_price'].toString());
  //     //     FocusScope.of(context).unfocus();
  //     //     couponcodetxt.text = '';
  //     //     toast_success(coupondata[0]['message'].toString());
  //     //   }
  //     //   else{
  //     //     FocusScope.of(context).unfocus();
  //     //     toast_warning(coupondata[0]['message'].toString());
  //     //   }
  //     //   print(data.toString());
  //     // }
  //
  //
  //     isapplycouponloading = false;
  //     update();
  //
  //   }
  // }

  var backButtonPressTime;
  static const snackBarDuration = Duration(seconds: 2);
  String? status, resp, direction = "forward";
  List ress = [];

  //--------------------------press again start---------------------------------------
  Future<bool> onWillPop() async {
    GetStorage().write('home_index', 0);
    Get.offAll(() => dashboard());
    return true;
  }

  //--------------------------press again end-----------------------------------------

  savepaymentinfo(payid, ordid, signature, pack_id,coupon_id) async {
    Timer _timer = Timer(Duration(seconds: 6), () async {
      GetStorage().write('home_index', 0);
      Get.offAll(() => dashboard());
    });

    // var data =
    //     await PaymentApis.complete_order(pack_id, ordid, payid, signature,'');

    _timer;
  }
  bool createorderloading = false;
  //,coupon_id
  get_create_order(amount,phone,email,desc,raz_key,package_id)async{

    createorderloading = true;
    update();

    var dd = DateTime.now().millisecondsSinceEpoch;
    var receipt = GetStorage().read('user_id').toString()+dd.toString();

    int Amount = int.parse(amount)*100;

    // var data = await PaymentApis.create_order(receipt.toString(),Amount, 'INR',package_id);
    //
    // createorderloading = false;
    // update();
    //
    // // log(data['data'].toString());
    // // print(data['data']['id'].toString());
    // if(data['status'].toString() == '1'){
    //   // Get.to(()=> razorpay(
    //   //   phone: "9946801100",
    //   //   email: "trogon@gmail.com",
    //   Get.to(()=> razorpay(
    //     phone: phone.toString(),
    //     email: email.toString(),
    //     desc: desc,
    //     amount: data['data']['amount'].toString(),
    //     razorp_key: raz_key,
    //     // razorp_key: 'rzp_test_lcjbRMiZLJjM4t',
    //     order_id: data['data']['id'].toString(),
    //     // order_id: '',
    //     id: package_id,
    //     // coupon_id: coupon_id.toString(),
    //     coupon_id: '',
    //
    //   ));
    // }


    // Get.to(Cashfree_page(
    //   amount: amount.toString(),
    //   package_id: package_id.toString(),
    //   receipt: receipt.toString(),
    //   currency: 'INR',
    //   cf_order_id: data['data']['cf_order_id'].toString(),
    //   payment_session_id: data['data']['payment_session_id'].toString(),
    //   order_id: data['data']['order_id'].toString(),
    //   coupon_id: coupon_id.toString(),
    // ));


  }

  int? loadingCreateOrderEMIIndex;
  bool isEmiLoading = true;
  List emiList = [];
  getEmi(installmentId) async {
    isEmiLoading = true;
    // var data = await PaymentApiHandler.installments_options(installmentId);
    // emiList = data['data'];
    isEmiLoading = false;
    update();
  }





}
