import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/l10n/app_localizations.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaystackScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;

  PaystackScreen(
      {Key? key,
      this.amount = 0.00,
      this.payment_type = "",
      this.payment_method_key = ""})
      : super(key: key);

  @override
  _PaystackScreenState createState() => _PaystackScreenState();
}

class _PaystackScreenState extends State<PaystackScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;

  WebViewController? _webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initializeController();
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
    print('called.........');
    var payment_details = '';
    _webViewController?.runJavaScriptReturningResult("document.body.innerText")
        .then((data) {
      if (data != null) {
        var decodedJSON = jsonDecode(data.toString());
        Map<String, dynamic> responseJSON = decodedJSON as Map<String, dynamic>;

        if (responseJSON["result"] == false) {
          ToastComponent.showDialog(responseJSON["message"] ?? "",
              context: context,
              duration: Toast.lengthLong, gravity: Toast.center);
          Navigator.pop(context);
        } else if (responseJSON["result"] == true) {
          print("a");
          payment_details = responseJSON['payment_details'];
          onPaymentSuccess(payment_details);
        }
      } else {
        // Handle case where data is null
        print("Error: No data received from JavaScript evaluation.");
      }
    })
        .catchError((error) {
      print("Error executing JavaScript: $error");
      // Handle error as needed
    });
  }


  onPaymentSuccess(payment_details) async {
    print("b");

    var paystackPaymentSuccessResponse = await PaymentRepository()
        .getPaystackPaymentSuccessResponse(
            payment_type: widget.payment_type,
            amount: widget.amount,
            combined_order_id: _combined_order_id,
            payment_details: payment_details);

    ToastComponent.showDialog(paystackPaymentSuccessResponse.message ?? '',
        context: context,
        duration: Toast.lengthLong, gravity: Toast.center);
    Navigator.pop(context);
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
          onPageFinished: (String url) {
            getData();
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.contains("/iyzico/payment/callback")) {
              getData();
            }
            return NavigationDecision.navigate;
          },
        ),
      );

    loadInitialUrl();
  }

  void loadInitialUrl() {
    String initial_url =
        "${AppConfig.BASE_URL}/paystack/init?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";

    if (widget.payment_type != null && widget.payment_type!.isNotEmpty) {
      initial_url = initial_url + "&referral_code=${widget.payment_type}";
    }
    debugPrint(initial_url);

    _webViewController?.loadRequest(Uri.parse(initial_url));
  }

  buildBody() {

    //print("init url");
    //print(initial_url);

    return SizedBox.expand(
      child: Container(
        child:WebViewWidget(controller: _webViewController ?? WebViewController())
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
        LangText(context: context).getLocal().paystack_screen_pay_with_paystack,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}
