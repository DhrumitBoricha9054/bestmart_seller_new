import 'dart:io';
import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:webview_flutter/webview_flutter.dart';

class RazorpayScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;
  String? sellerPackageId;
  String? refferalCode;
  String? couponCode;
  String? gstNo;
  String? companyName;

  RazorpayScreen({
    Key? key,
    this.amount = 0.00,
    this.payment_type = "",
    this.payment_method_key = "",
    this.sellerPackageId,
    this.refferalCode,
    this.couponCode,
    this.gstNo,
    this.companyName,
  }) : super(key: key);

  @override
  _RazorpayScreenState createState() => _RazorpayScreenState();
}

class _RazorpayScreenState extends State<RazorpayScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;

  WebViewController? _webViewController;
  bool isPaymentApiLoading = false;
  String initial_url = '';

  @override
  void initState() {
    super.initState();
    initial_url =
        "${AppConfig.BASE_URL}/razorpay/pay-with-razorpay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";
    if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
      initial_url = initial_url + "&referral_code=${widget.refferalCode}";
    }
    if (widget.couponCode != null && widget.couponCode!.isNotEmpty) {
      initial_url = initial_url + "&coupon_code=${widget.couponCode}";
    }

    if (widget.gstNo != null &&
        widget.gstNo!.isNotEmpty &&
        widget.companyName != null &&
        widget.companyName!.isNotEmpty) {
      initial_url = initial_url +
          "&gst_number=${widget.gstNo}" +
          "&company_name=${widget.companyName}";
    }
    debugPrint("Initial Url " + initial_url);
    initializeController();
  }

  void initializeController() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onPageFinished: (page) {
            print(page.toString());
            getData();
          },
        ),
      );
  }


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: Stack(
          children: [
            WebViewWidget(controller: _webViewController ?? WebViewController()),
            // WebView(
            //   debuggingEnabled: false,
            //   javascriptMode: JavascriptMode.unrestricted,
            //   onWebViewCreated: (controller) {
            //     _webViewController = controller;
            //     _webViewController.loadUrl(initial_url);
            //   },
            //   onWebResourceError: (error) {},
            //   onPageFinished: (page) {
            //     print(page.toString());
            //     getData();
            //   },
            // ),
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
      ),
    );
  }

  void getData() {
    print('called.........');
    Map<String, dynamic> payment_details;

    _webViewController
        ?.runJavaScriptReturningResult("document.body.innerText")
        .then((data) {
      try {
        String jsonString = data.toString(); // Cast Object to String explicitly
        print("Payment Response $jsonString");
        Map<String, dynamic> responseJSON;
        if (Platform.isAndroid) {
          jsonString = jsonString.substring(1, jsonString.length - 1).replaceAll(r'\', "");
          responseJSON = jsonDecode(jsonString);
        } else {
          responseJSON = jsonDecode(jsonString);
        }
        if (responseJSON["result"] == false) {
          ToastComponent.showDialog(responseJSON["message"],
              context: context,
              duration: Toast.lengthLong, gravity: Toast.center);
          Navigator.pop(context);
        } else if (responseJSON["result"] == true) {
          isPaymentApiLoading = true;
          setState(() {});
          payment_details = responseJSON['payment_details'];
          onPaymentSuccess(jsonEncode(payment_details),
              refferalCode: payment_details['referral_code']);
        }
      } on Exception catch (e) {
        print("Error parsing payment response: $e");
      }
    });
  }


  onPaymentSuccess(payment_details, {String? refferalCode}) async {
    var razorpayPaymentSuccessResponse = await PaymentRepository()
        .getRazorpayPaymentSuccessResponse(
            payment_type: widget.payment_type,
            amount: widget.amount,
            combined_order_id: _combined_order_id,
            sellerPackageId: widget.sellerPackageId ?? '',
            payment_details: payment_details,
            companyName: widget.companyName,
            refferalCode: refferalCode,
            gstNo: widget.gstNo);
    isPaymentApiLoading = false;
    setState(() {});

    ToastComponent.showDialog(razorpayPaymentSuccessResponse.message ?? '',
        context: context,
        duration: Toast.lengthLong, gravity: Toast.center);
    Navigator.pop(context);
    return;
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
        LangText(context: context).getLocal().razorpay_screen_pay_with_razorpay,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}
