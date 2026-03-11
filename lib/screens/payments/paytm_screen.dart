import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/repositories/profile_repository.dart';
import '../../repositories/payment_repository.dart';

class PaytmScreen extends StatefulWidget {
  final double? amount;
  final String? payment_type;
  final String? payment_method_key;
  final String? sellerPackageId;
  final String? refferalCode;
  final String? coupon_code;
  final String? gstNo;
  final String? companyName;

  PaytmScreen({
    Key? key,
    this.amount = 0.00,
    this.payment_type = "",
    this.payment_method_key = "",
    this.sellerPackageId,
    this.refferalCode,
    this.coupon_code,
    this.gstNo,
    this.companyName,
  }) : super(key: key);

  @override
  _PaytmScreenState createState() => _PaytmScreenState();
}

class _PaytmScreenState extends State<PaytmScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;
  late WebViewController _webViewController; // Use late to ensure it's initialized before use
  bool isPaymentApiLoading = false;

  @override
  void initState() {
    super.initState();
    initializeController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadInitialUrl();
    });
  }

  void initializeController() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onPageFinished: (page) {
            if (page.contains("/paytm/payment/callback")) {
              getData();
            }
          },
        ),
      );
  }

  void loadInitialUrl() {
    String initial_url =
        "${AppConfig.BASE_URL}/paytm/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";

    if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
      initial_url = "$initial_url&referral_code=${widget.refferalCode}";
    }

    if (widget.coupon_code != null && widget.coupon_code!.isNotEmpty) {
      initial_url = "$initial_url&coupon_code=${widget.coupon_code}";
    }
    if (widget.gstNo != null &&
        widget.gstNo!.isNotEmpty &&
        widget.companyName != null &&
        widget.companyName!.isNotEmpty) {
      initial_url = "$initial_url&gst_number=${widget.gstNo}&company_name=${widget.companyName}";
    }

    print(initial_url);

    if (_webViewController != null) {
      _webViewController.loadRequest(Uri.parse(initial_url));
    } else {
      // Handle the case where _webViewController is null
      print("WebViewController is not initialized.");
    }
  }

  checkPhoneAvailability() async {
    var phoneEmailAvailabilityResponse =
    await ProfileRepository().getPhoneEmailAvailabilityResponse();
    if (phoneEmailAvailabilityResponse.phone_available == false) {
      ToastComponent.showDialog(
          phoneEmailAvailabilityResponse.phone_available_message ?? '',
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      Navigator.of(context).pop();
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: buildBody(),
      ),
    );
  }

  void getData() {
    _webViewController
        ?.runJavaScriptReturningResult("document.body.innerText")
        .then((data) {
      try {
        if (data is String) {
          // Ensure data is treated as String
          print("Payment Response $data");

          Map<String, dynamic> responseJSON;
          if (Platform.isAndroid) {
            // Manipulate data for Android if necessary
            responseJSON = jsonDecode(
                data.substring(1, data.length - 1).replaceAll(r'\', ""));
          } else {
            // Directly decode data for other platforms
            responseJSON = jsonDecode(data);
          }

          if (responseJSON["result"] == false) {
            ToastComponent.showDialog(responseJSON["message"],
                context: context,
                duration: Toast.lengthLong, gravity: Toast.center);
            Navigator.pop(context);
          } else if (responseJSON["result"] == true) {
            setState(() {
              isPaymentApiLoading = true;
            });
            var payment_details = responseJSON['payment_details'];
            onPaymentSuccess(jsonEncode(payment_details),
                refferalCode: payment_details['referral_code']);
          }
        }
      } catch (e) {
        // Handle exceptions as needed
        print("Error parsing payment response: $e");
      }
    });
  }

  buildBody() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          WebViewWidget(controller: _webViewController),
          if (isPaymentApiLoading)
            Container(
              color: Colors.white,
              constraints: BoxConstraints.expand(),
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: MyTheme.app_accent_color,
                      strokeWidth: 1.0,
                    ),
                    SizedBox(
                      height: 30.0,
                    ),
                    Text(
                      "Please do not press back or close the app while we are processing your payment.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.0,
                        color: Colors.red,
                      ),
                    )
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(Icons.arrow_back, color: MyTheme.dark_grey),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Text(
        LangText(context: context).getLocal().paytm_screen_pay_with_paytm,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  onPaymentSuccess(payment_details, {String? refferalCode}) async {
    var razorpayPaymentSuccessResponse =
    await PaymentRepository().getPayTMPaymentSuccessResponse(
      payment_type: widget.payment_type,
      amount: widget.amount ?? 0,
      combined_order_id: _combined_order_id,
      sellerPackageId: widget.sellerPackageId ?? "",
      payment_details: payment_details,
      gstNo: widget.gstNo,
      companyName: widget.companyName,
      refferalCode: refferalCode,
    );
    setState(() {
      isPaymentApiLoading = false;
    });

    ToastComponent.showDialog(razorpayPaymentSuccessResponse.message ?? '',
        context: context,
        duration: Toast.lengthLong, gravity: Toast.center);
    Navigator.pop(context);
  }
}








// import 'dart:io';
// import 'package:active_ecommerce_seller_app/app_config.dart';
// import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
// import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_seller_app/my_theme.dart';
// import 'package:active_ecommerce_seller_app/repositories/profile_repository.dart';
// import 'package:flutter/material.dart';
// import 'package:toast/toast.dart';
// import 'dart:convert';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import '../../repositories/payment_repository.dart';
//
// class PaytmScreen extends StatefulWidget {
//   double? amount;
//   String? payment_type;
//   String? payment_method_key;
//   String? sellerPackageId;
//   String? refferalCode;
//   String? coupon_code;
//   String? gstNo;
//   String? companyName;
//
//   PaytmScreen({
//     Key? key,
//     this.amount = 0.00,
//     this.payment_type = "",
//     this.payment_method_key = "",
//     this.sellerPackageId,
//     this.refferalCode,
//     this.coupon_code,
//     this.gstNo,
//     this.companyName,
//   }) : super(key: key);
//
//   @override
//   _PaytmScreenState createState() => _PaytmScreenState();
// }
//
// class _PaytmScreenState extends State<PaytmScreen> {
//   int _combined_order_id = 0;
//   bool _order_init = false;
//   WebViewController? _webViewController;
//   bool isPaymentApiLoading = false;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     print("Hello ${widget.amount}");
//     initializeController();
//
//     // checkPhoneAvailability().then((val) {
//     // });
//   }
//
//   void initializeController() {
//     _webViewController = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(const Color(0x00000000))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             // Update loading bar.
//           },
//           onPageStarted: (String url) {},
//           onWebResourceError: (WebResourceError error) {},
//           onPageFinished: (page) {
//             if (page.contains("/paytm/payment/callback")) {
//               getData();
//             }
//           },
//         ),
//       );
//
//     String initial_url =
//         "${AppConfig.BASE_URL}/paytm/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";
//
//     if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
//       initial_url = initial_url + "&referral_code=${widget.refferalCode}";
//     }
//
//     if (widget.coupon_code != null && widget.coupon_code!.isNotEmpty) {
//       initial_url = initial_url + "&coupon_code=${widget.coupon_code}";
//     }
//     if (widget.gstNo != null &&
//         widget.gstNo!.isNotEmpty &&
//         widget.companyName != null &&
//         widget.companyName!.isNotEmpty) {
//       initial_url = initial_url +
//           "&gst_number=${widget.gstNo}" +
//           "&company_name=${widget.companyName}";
//     }
//
//     print(initial_url);
//
//     //buildBody();
//   }
//
//   checkPhoneAvailability() async {
//     var phoneEmailAvailabilityResponse =
//         await ProfileRepository().getPhoneEmailAvailabilityResponse();
//     print(phoneEmailAvailabilityResponse.toString());
//     if (phoneEmailAvailabilityResponse.phone_available == false) {
//       ToastComponent.showDialog(
//           phoneEmailAvailabilityResponse.phone_available_message ?? '',
//           context: context,
//           gravity: Toast.center,
//           duration: Toast.lengthLong);
//       Navigator.of(context).pop();
//       return;
//     }
//     return;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: buildAppBar(context),
//         body: buildBody(),
//       ),
//     );
//   }
//
//   void getData() {
//     Map<String, dynamic> payment_details;
//     _webViewController
//         ?.runJavaScriptReturningResult("document.body.innerText")
//         .then((data) {
//       try {
//         if (data is String) {
//           // Ensure data is treated as String
//           print("Payment Response $data");
//
//           Map<String, dynamic> responseJSON;
//           if (Platform.isAndroid) {
//             // Manipulate data for Android if necessary
//             responseJSON = jsonDecode(
//                 data.substring(1, data.length - 1).replaceAll(r'\', ""));
//           } else {
//             // Directly decode data for other platforms
//             responseJSON = jsonDecode(data);
//           }
//
//           if (responseJSON["result"] == false) {
//             ToastComponent.showDialog(responseJSON["message"],
//                 context: context,
//                 duration: Toast.lengthLong, gravity: Toast.center);
//             Navigator.pop(context);
//           } else if (responseJSON["result"] == true) {
//             isPaymentApiLoading = true;
//             setState(() {});
//             payment_details = responseJSON['payment_details'];
//             onPaymentSuccess(jsonEncode(payment_details),
//                 refferalCode: payment_details['referral_code']);
//           }
//         }
//       } catch (e) {
//         // Handle exceptions as needed
//         print("Error parsing payment response: $e");
//       }
//     });
//   }
//
//   buildBody() {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: MediaQuery.of(context).size.height,
//       child: Stack(
//         children: [
//           WebViewWidget(controller: _webViewController ?? WebViewController()),
//           // WebView(
//           //   debuggingEnabled: true,
//           //   javascriptMode: JavascriptMode.unrestricted,
//           //   onPageStarted: (String onPageStart) {
//           //     print("Start Page " + onPageStart);
//           //   },
//           //   onWebViewCreated: (controller) {
//           //     _webViewController = controller;
//           //     _webViewController.loadUrl(initial_url);
//           //   },
//           //   onWebResourceError: (error) {
//           //     //(error.description);
//           //     //print(error.errorCode);
//           //   },
//           //   onPageFinished: (page) {
//           //     if (page.contains("/paytm/payment/callback")) {
//           //       getData();
//           //     }
//           //   },
//           // ),
//           if (isPaymentApiLoading)
//             Container(
//               color: Colors.white,
//               constraints: BoxConstraints.expand(),
//               padding: EdgeInsets.symmetric(horizontal: 40.0),
//               child: Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(
//                       color: MyTheme.app_accent_color,
//                       strokeWidth: 1.0,
//                     ),
//                     SizedBox(
//                       height: 30.0,
//                     ),
//                     Text(
//                       "Please do not press back or close the app while we are processing your payment.",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 16.0,
//                         color: Colors.red,
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             )
//         ],
//       ),
//     );
//   }
//
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       centerTitle: true,
//       leading: Builder(
//         builder: (context) => IconButton(
//           icon: Icon(Icons.arrow_back, color: MyTheme.dark_grey),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       title: Text(
//         AppLocalizations.of(context)!.paytm_screen_pay_with_paytm,
//         style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
//       ),
//       elevation: 0.0,
//       titleSpacing: 0,
//     );
//   }
//
//   onPaymentSuccess(payment_details, {String? refferalCode}) async {
//     var razorpayPaymentSuccessResponse =
//         await PaymentRepository().getPayTMPaymentSuccessResponse(
//       payment_type: widget.payment_type,
//       amount: widget.amount ?? 0,
//       combined_order_id: _combined_order_id,
//       sellerPackageId: widget.sellerPackageId ?? "",
//       payment_details: payment_details,
//       gstNo: widget.gstNo,
//       companyName: widget.companyName,
//       refferalCode: refferalCode,
//     );
//     isPaymentApiLoading = false;
//     setState(() {});
//
//     ToastComponent.showDialog(razorpayPaymentSuccessResponse.message ?? '',
//         context: context,
//         duration: Toast.lengthLong, gravity: Toast.center);
//     Navigator.pop(context);
//     return;
//   }
// }
