import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaypalScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;

  PaypalScreen(
      {Key? key,
      this.amount = 0.00,
      this.payment_type = "",
      this.payment_method_key = ""})
      : super(key: key);

  @override
  _PaypalScreenState createState() => _PaypalScreenState();
}

class _PaypalScreenState extends State<PaypalScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;
  String _initial_url = "";
  bool _initial_url_fetched = false;

  WebViewController? _webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    initializeController();
    // on cart payment need proper order id
    getSetInitialUrl();
  }

  getSetInitialUrl() async {
    var paypalUrlResponse = await PaymentRepository().getPaypalUrlResponse(
        payment_type: widget.payment_type,
        combined_order_id: _combined_order_id,
        amount: widget.amount);
    if (paypalUrlResponse.result == false) {
      ToastComponent.showDialog(paypalUrlResponse.message ?? '',
          context: context,
          gravity: Toast.center, duration: Toast.lengthLong);
      Navigator.of(context).pop();
      return;
    }

    _initial_url = paypalUrlResponse.url ?? '';
    _initial_url_fetched = true;

    setState(() {});

    print(_initial_url);
    print(_initial_url_fetched);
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
          onPageFinished: (page) {
            //print(page.toString());

            if (page.contains("/paypal/payment/done")) {
              getData();
            } else if (page.contains("/paypal/payment/cancel")) {
              ToastComponent.showDialog("Payment cancelled",
                  context: context,
                  gravity: Toast.center, duration: Toast.lengthLong);
              Navigator.of(context).pop();
              return;
            }
          },
          onWebResourceError: (WebResourceError error) {},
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
        body: buildBody(),
      ),
    );
  }

  void getData() async {
    try {
      var data = await _webViewController?.runJavaScriptReturningResult("document.body.innerText");
      var decodedJSON = jsonDecode(data.toString());
      Map<String, dynamic> responseJSON = jsonDecode(decodedJSON);
      ToastComponent.showDialog(responseJSON["message"],
          context: context,
          duration: Toast.lengthLong, gravity: Toast.center);
      Navigator.pop(context);
    } catch (e) {
      print("Error getting data from WebView: $e");
      // Handle error as needed
    }
  }


  buildBody() {
    if (_initial_url_fetched == false) {
      return Container(
        child: Center(
          child: Text(
              LangText(context: context).getLocal().paypal_screen_fetching_paypal_url),
        ),
      );
    } else {
      return SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child:WebViewWidget(controller: _webViewController ?? WebViewController())

          // WebView(
          //   debuggingEnabled: false,
          //   javascriptMode: JavascriptMode.unrestricted,
          //   onWebViewCreated: (controller) {
          //     _webViewController = controller;
          //     _webViewController.loadUrl(_initial_url);
          //   },
          //   onWebResourceError: (error) {},
          //
          // ),
        ),
      );
    }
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
        LangText(context: context).getLocal().paypal_screen_pay_with_paypal,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}
