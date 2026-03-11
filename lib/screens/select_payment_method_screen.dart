import 'dart:convert';
import 'package:active_ecommerce_seller_app/screens/payment_success_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/bkash_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/iyzico_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/offline_payment_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/paypal_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/paytm_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/razorpay_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/stripe_screen.dart';
import 'package:active_ecommerce_seller_app/screens/phone_pe_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:toast/toast.dart';
import '../app_config.dart';
import '../custom/input_decorations.dart';
import '../custom/loading.dart';
import '../custom/localization.dart';
import '../custom/my_app_bar.dart';
import '../custom/route_transaction.dart';
import '../custom/toast_component.dart';
import '../data_model/common_response.dart';
import '../data_model/message_master.dart';
import '../data_model/payment_type_response.dart';
import '../data_model/seller_package_response.dart';
import '../helpers/common_utils.dart';
import '../helpers/shared_value_helper.dart';
import '../helpers/shop_info_helper.dart';
import '../my_theme.dart';
import '../repositories/payment_repository.dart';
import '../repositories/shop_repository.dart';
import 'main.dart';

class SelectPaymentMethodScreen extends StatefulWidget {
  List<PaymentTypeResponse> onlinePaymentList = [];
  List<PaymentTypeResponse> offlinePaymentList = [];
  List<PaymentTypeResponse> rewardPaymentList = [];
  PaymentTypeResponse? selectedOfflinePaymentTypeValue;
  PaymentTypeResponse? selectedOnlinePaymentTypeValue;
  PaymentTypeResponse? selectedRewardPaymentTypeValue;
  String refferalCode;
  String couponCode;
  String gstNo;
  String companyName;
  String packageID;
  String amount;
  String phone;

  SelectPaymentMethodScreen({
    super.key,
    required this.onlinePaymentList,
    required this.offlinePaymentList,
    required this.rewardPaymentList,
    required this.selectedOfflinePaymentTypeValue,
    required this.selectedOnlinePaymentTypeValue,
    required this.selectedRewardPaymentTypeValue,
    required this.refferalCode,
    required this.couponCode,
    required this.gstNo,
    required this.companyName,
    required this.packageID,
    required this.amount,
    required this.phone,
  });

  @override
  State<SelectPaymentMethodScreen> createState() =>
      _SelectPaymentMethodScreenState();
}

class _SelectPaymentMethodScreenState extends State<SelectPaymentMethodScreen> {
  var _selected_payment_method_index;
  var _selected_payment_method = "";
  var _selected_payment_method_key = "";
  List<Package> _packages = [];
  int subscribedPackageIndex = -1;
  Loading loading = Loading();

  Future<bool> getPackageList() async {
    try {
      SellerPackageResponse response =
          await ShopRepository().getSellerPackageRequest();
      response.data?.forEach((element) {
        _packages.add(element);
      });
      int selectIndex = -1;
      for (int i = 0; i < _packages.length; i++) {
        Package iPackage = _packages[i];
        if (iPackage.id.toString() == sellerPackageId.$.toString()) {
          // subscribedPackageIndex =i;
          selectIndex = i;
          iPackage.isSubscibed = true;
          print("subscribedPackageIndex $subscribedPackageIndex");
        } else {
          iPackage.isSubscibed = false;
        }
      }
      subscribedPackageIndex = selectIndex;
    } on Exception catch (e) {
      // TODO
      print(e.toString());
    }

    setState(() {});
    return true;
  }

  @override
  void initState() {
    // TODO: implement initState
    print(_selected_payment_method);
    print(_selected_payment_method_key);
    super.initState();
  }

  Future<CommonResponse> callRewardPointPaymentApi(
      {required packageId, required totalAmount}) async {
    Uri url = Uri.parse("https://bestmart.in/api/v2/paymentforrewordpointapi");

    var post_body = jsonEncode({
      "payment_type": "seller_package_payment",
      "package_id": packageId,
      "amount": totalAmount
    });
    print(post_body);

    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
          "Authorization": "Bearer ${access_token.$}",
        },
        body: post_body);

    print("chat list " + response.body.toString());

    return commonResponseFromJson(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(context: context, title: "Select payment type").show(),
      bottomNavigationBar: buildBottomAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            if (widget.onlinePaymentList.length > 0) ...[
              Text(
                "Online Payment",
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(
                    height: 14,
                  );
                },
                itemCount: widget.onlinePaymentList.length,
                scrollDirection: Axis.vertical,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: buildOnlinePaymentMethodItemCard(index),
                  );
                },
              ),
              SizedBox(
                height: 15,
              )
            ],
            if (widget.offlinePaymentList.length > 0) ...[
              Text(
                "Offline Payment",
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(
                    height: 14,
                  );
                },
                itemCount: widget.offlinePaymentList.length,
                scrollDirection: Axis.vertical,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: buildOfflinePaymentMethodItemCard(index),
                  );
                },
              ),
              SizedBox(
                height: 15,
              )
            ],
            if (widget.rewardPaymentList.length > 0) ...[
              Text(
                "Reward Payment",
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(
                    height: 14,
                  );
                },
                itemCount: widget.rewardPaymentList.length,
                scrollDirection: Axis.vertical,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: buildRewardPaymentMethodItemCard(index),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  GestureDetector buildOnlinePaymentMethodItemCard(index) {
    return GestureDetector(
      onTap: () {
        onOnlinePaymentMethodItemTap(index);
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 400),
            decoration: BoxDecorations.buildBoxDecoration_1().copyWith(
                border: Border.all(
                    color: _selected_payment_method_key ==
                            widget.onlinePaymentList[index].payment_type_key
                        ? MyTheme.app_accent_color
                        : MyTheme.light_grey,
                    width: _selected_payment_method_key ==
                            widget.onlinePaymentList[index].payment_type_key
                        ? 2.0
                        : 0.0)),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Container(
                      width: 100,
                      height: 100,
                      child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child:
                              /*Image.asset(
                          _paymentTypeList[index].image,
                          fit: BoxFit.fitWidth,
                        ),*/
                              FadeInImage.assetNetwork(
                            placeholder: 'assets/logo/app_logo.png',
                            image: widget.onlinePaymentList[index]
                                        .payment_type ==
                                    "manual_payment"
                                ? widget.onlinePaymentList[index].image ?? ''
                                : widget.onlinePaymentList[index].image ?? '',
                            fit: BoxFit.fitWidth,
                          ))),
                  Container(
                    // width: 160,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            widget.onlinePaymentList[index].title ?? '',
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(
                                color: MyTheme.font_grey,
                                fontSize: 14,
                                height: 1.6,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: buildPaymentMethodCheckContainer(
                _selected_payment_method_key ==
                    widget.onlinePaymentList[index].payment_type_key),
          )
        ],
      ),
    );
  }

  GestureDetector buildOfflinePaymentMethodItemCard(index) {
    return GestureDetector(
      onTap: () {
        onOfflinePaymentMethodItemTap(index);
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 400),
            decoration: BoxDecorations.buildBoxDecoration_1().copyWith(
                border: Border.all(
                    color: _selected_payment_method_key ==
                            widget.offlinePaymentList[index].payment_type_key
                        ? MyTheme.app_accent_color
                        : MyTheme.light_grey,
                    width: _selected_payment_method_key ==
                            widget.offlinePaymentList[index].payment_type_key
                        ? 2.0
                        : 0.0)),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Container(
                      width: 100,
                      height: 100,
                      child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child:
                              /*Image.asset(
                          _paymentTypeList[index].image,
                          fit: BoxFit.fitWidth,
                        ),*/
                              FadeInImage.assetNetwork(
                            placeholder: 'assets/logo/app_logo.png',
                            image: widget.offlinePaymentList[index]
                                        .payment_type ==
                                    "manual_payment"
                                ? widget.offlinePaymentList[index].image ?? ''
                                : widget.offlinePaymentList[index].image ?? '',
                            fit: BoxFit.fitWidth,
                          ))),
                  Container(
                    width: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            widget.offlinePaymentList[index].title ?? '',
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(
                                color: MyTheme.font_grey,
                                fontSize: 14,
                                height: 1.6,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: buildPaymentMethodCheckContainer(
                _selected_payment_method_key ==
                    widget.offlinePaymentList[index].payment_type_key),
          )
        ],
      ),
    );
  }

  GestureDetector buildRewardPaymentMethodItemCard(index) {
    return GestureDetector(
      onTap: () {
        onRewardPaymentMethodItemTap(index);
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 400),
            decoration: BoxDecorations.buildBoxDecoration_1().copyWith(
                border: Border.all(
                    color: _selected_payment_method_key ==
                            widget.rewardPaymentList[index].payment_type_key
                        ? MyTheme.app_accent_color
                        : MyTheme.light_grey,
                    width: _selected_payment_method_key ==
                            widget.rewardPaymentList[index].payment_type_key
                        ? 2.0
                        : 0.0)),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Container(
                      width: 100,
                      height: 100,
                      child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child:
                              /*Image.asset(
                          _paymentTypeList[index].image,
                          fit: BoxFit.fitWidth,
                        ),*/
                              FadeInImage.assetNetwork(
                            placeholder: 'assets/logo/app_logo.png',
                            image: widget.rewardPaymentList[index]
                                        .payment_type ==
                                    "manual_payment"
                                ? widget.rewardPaymentList[index].image ?? ''
                                : widget.rewardPaymentList[index].image ?? '',
                            fit: BoxFit.fitWidth,
                          ))),
                  Container(
                    width: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            widget.rewardPaymentList[index].title ?? '',
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(
                                color: MyTheme.font_grey,
                                fontSize: 14,
                                height: 1.6,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: buildPaymentMethodCheckContainer(
                _selected_payment_method_key ==
                    widget.rewardPaymentList[index].payment_type_key),
          )
        ],
      ),
    );
  }

  onOnlinePaymentMethodItemTap(index) {
    if (_selected_payment_method_key !=
        widget.onlinePaymentList[index].payment_type_key) {
      setState(() {
        _selected_payment_method_index = index;
        _selected_payment_method =
            widget.onlinePaymentList[index].payment_type ?? '';
        _selected_payment_method_key =
            widget.onlinePaymentList[index].payment_type_key ?? '';
      });
    }

    print(_selected_payment_method);
    print(_selected_payment_method_key);
    print(widget.amount);
  }

  onOfflinePaymentMethodItemTap(index) {
    if (_selected_payment_method_key !=
        widget.offlinePaymentList[index].payment_type_key) {
      setState(() {
        _selected_payment_method_index = index;
        _selected_payment_method =
            widget.offlinePaymentList[index].payment_type ?? '';
        _selected_payment_method_key =
            widget.offlinePaymentList[index].payment_type_key ?? '';
      });
    }

    print(_selected_payment_method);
    print(_selected_payment_method_key);
    print(widget.amount);
  }

  onRewardPaymentMethodItemTap(index) {
    if (_selected_payment_method_key !=
        widget.rewardPaymentList[index].payment_type_key) {
      setState(() {
        _selected_payment_method_index = index;
        _selected_payment_method =
            widget.rewardPaymentList[index].payment_type ?? '';
        _selected_payment_method_key =
            widget.rewardPaymentList[index].payment_type_key ?? '';
      });
    }

    print(_selected_payment_method);
    print(_selected_payment_method_key);
    print(widget.amount);
  }

  Widget buildPaymentMethodCheckContainer(bool check) {
    return AnimatedOpacity(
      duration: Duration(milliseconds: 400),
      opacity: check ? 1 : 0,
      child: Container(
        height: 16,
        width: 16,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0), color: Colors.green),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Icon(Icons.check, color: Colors.white, size: 10),
        ),
      ),
    );
  }

  BottomAppBar buildBottomAppBar(BuildContext context) {
    return BottomAppBar(
        child: _selected_payment_method != "" &&
                _selected_payment_method_key != ""
            ? Container(
                color: Colors.transparent,
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            backgroundColor: MyTheme.app_accent_color,
                            disabledBackgroundColor: MyTheme.grey_153,
                            minimumSize:
                                Size(MediaQuery.of(context).size.width, 50.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0.0),
                            )),
                        child: Text(
                          "Check out",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600),
                        ),
                        onPressed: () async {
                          // onPressPlaceOrderOrProceed();
                          if (_selected_payment_method == "manual_payment") {
                            print(widget.amount);

                            MyTransaction(context: context).push(OfflineScreen(
                              details: widget
                                  .selectedOfflinePaymentTypeValue?.details,
                              refferalCode: widget.refferalCode,
                              gstNo: widget.gstNo,
                              companyName: widget.companyName,
                              couponCode: widget.couponCode,
                              rechargeAmount:
                                  double.parse(widget.amount.toString()) +
                                      (double.parse(widget.amount.toString()) *
                                          0.18),
                              paymentMethodName:
                                  widget.selectedOfflinePaymentTypeValue?.title,
                              package_id:
                                  int.parse(widget.packageID.toString()),
                            ));
                          } else if (_selected_payment_method == "paytm") {
                            double includeGstAmount = double.parse(widget.amount
                                    .replaceAll(",", "")
                                    .replaceAll("Rs", "")) +
                                (double.parse(widget.amount
                                        .replaceAll(",", "")
                                        .replaceAll("Rs", "")) *
                                    0.18);
                            sendPaymentPage(
                                payment_method_key:
                                    _selected_payment_method_key,
                                amount: includeGstAmount,
                                package_id: widget.packageID);

                            print(_selected_payment_method_key);
                            print(includeGstAmount);
                            print(widget.packageID);
                          } else if (_selected_payment_method == "phonepe") {
                            double includeGstAmount = double.parse(widget.amount
                                    .replaceAll(",", "")
                                    .replaceAll("Rs", "")) +
                                (double.parse(widget.amount
                                        .replaceAll(",", "")
                                        .replaceAll("Rs", "")) *
                                    0.18);

                            callPhonePeAPI(
                              userId: seller_id.$,
                              phone: widget.phone,
                              amount: includeGstAmount,
                              packageId: widget.packageID,
                              referralCode: widget.refferalCode,
                              couponCode: widget.couponCode,
                              companyName: widget.companyName,
                              gstNumber: widget.gstNo,
                            );
                          } else if (_selected_payment_method ==
                              "reward_point") {
                            double includeGstAmount = double.parse(widget.amount
                                    .replaceAll(",", "")
                                    .replaceAll("Rs", "")) +
                                (double.parse(widget.amount
                                        .replaceAll(",", "")
                                        .replaceAll("Rs", "")) *
                                    0.18);

                            print(_selected_payment_method_key);
                            print(includeGstAmount);
                            print(widget.packageID);

                            var response = await callRewardPointPaymentApi(
                                packageId: widget.packageID,
                                totalAmount: includeGstAmount);

                            if (response.result == true) {
                              Navigator.pushAndRemoveUntil(context,
                                  MaterialPageRoute(
                                builder: (context) {
                                  return TansactionSucssecView();
                                },
                              ), (route) => false);
                            } else if (response.result == false) {
                              CommonUtils.showRedToast(
                                  response.message ?? '', context);
                            }
                          }
                        },
                      ),
                    )
                  ],
                ),
              )
            : SizedBox());
  }

  Future<void> callPhonePeAPI({
    required int userId,
    required String phone,
    required var amount,
    required String packageId,
    required String referralCode,
    required String couponCode,
    required String companyName,
    required String gstNumber,
  }) async {
    const String url = 'https://bestmart.in/api/v2/phonepe/pay-with-phonepe';

    final Map<String, dynamic> body = {
      "user_id": userId,
      "phone": phone,
      "amount": amount,
      "payment_option": "phonepe",
      "payment_type": "seller_package_payment",
      "package_id": packageId,
      "referral_code": referralCode,
      "coupon_code": couponCode,
      "company_name": companyName,
      "gst_number": gstNumber
    };

    print(body);

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final String redirectUrl = responseBody['url'];
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PhonePeWebViewPage(url: redirectUrl),
          ),
        );
      } else {
        // Error occurred
        print('Failed to call API. Status code: ${response.statusCode}');
        print('Error body: ${response.body}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  sendPaymentPage({String? package_id, String? payment_method_key, amount}) {
    switch (payment_method_key) {
      case "stripe":
        MyTransaction(context: context)
            .push(StripeScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        break;

      case "iyzico":
        MyTransaction(context: context)
            .push(IyzicoScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        ;
        break;

      case "bkash":
        MyTransaction(context: context)
            .push(BkashScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        ;
        break;

      case "paytm":
        if (seller_phone.$ != null && seller_phone.$.isNotEmpty) {
          MyTransaction(context: context)
              .push(PaytmScreen(
            amount: double.parse(amount.toString()),
            payment_method_key: payment_method_key,
            payment_type: "seller_package_payment",
            sellerPackageId: package_id,
            refferalCode: widget.refferalCode,
            coupon_code: widget.couponCode,
            gstNo: widget.gstNo,
            companyName: widget.companyName,
          ))
              .then((value) async {
            await ShopInfoHelper().setShopInfo();
            _packages.clear();
            getPackageList();
            setState(() {});
          });
          ;
        } else {
          showEnterEmailDialog(
              amount: amount,
              package_id: package_id ?? '',
              payment_method_key: payment_method_key ?? '');
        }
        break;

      case "razorpay":
        MyTransaction(context: context)
            .push(RazorpayScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
          sellerPackageId: package_id,
          refferalCode: widget.refferalCode,
          couponCode: widget.couponCode,
          gstNo: widget.gstNo,
          companyName: widget.companyName,
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });

        break;
      case "paypal_payment":
        MyTransaction(context: context)
            .push(PaypalScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        break;
      default:
        break;
    }
  }

  Widget getTextField({
    TextEditingController? controller,
    TextInputAction? textInputAction,
    String? hint,
  }) {
    return Container(
      height: 36,
      child: TextField(
        controller: controller,
        textInputAction: textInputAction,
        keyboardType: TextInputType.phone,
        autofocus: false,
        decoration: InputDecorations.buildInputDecoration_1(
            hint_text: hint, fillColor: Colors.grey.shade50),
      ),
    );
  }

  void showEnterEmailDialog(
      {double? amount, String? payment_method_key, String? package_id}) {
    TextEditingController phoneController = TextEditingController();
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              title: Text("Please enter phone"),
              content: getTextField(
                  controller: phoneController,
                  hint: "Phone",
                  textInputAction: TextInputAction.done),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(color: Colors.red),
                    )),
                TextButton(
                    onPressed: () {
                      if (phoneController.text.isNotEmpty) {
                        Navigator.pop(context);
                        updatePhone(
                            phone: phoneController.text,
                            amount: amount ?? 0.0,
                            payment_method_key: payment_method_key ?? '',
                            package_id: package_id ?? '');
                      }
                    },
                    child: Text(
                      "Continue",
                      style: TextStyle(color: Colors.green),
                    ))
              ],
            );
          });
        });
  }

  void updatePhone(
      {String? phone,
      double? amount,
      String? payment_method_key,
      String? package_id}) async {
    MessageMaster messageMaster =
        await PaymentRepository().updateProfileEmail(phone: phone ?? '');
    if (messageMaster.success ?? true) {
      seller_phone.$ = phone ?? '';
      seller_phone.save();
      MyTransaction(context: context).push(PaytmScreen(
        amount: double.parse(amount.toString()),
        payment_method_key: payment_method_key,
        payment_type: "seller_package_payment",
        sellerPackageId: package_id,
        refferalCode: widget.refferalCode,
        coupon_code: widget.couponCode,
      ));
    }
  }
}

class BoxDecorations {
  static BoxDecoration buildBoxDecoration_1({double radius = 6.0}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.08),
          blurRadius: 20,
          spreadRadius: 0.0,
          offset: Offset(0.0, 10.0), // shadow direction: bottom right
        )
      ],
    );
  }
}
