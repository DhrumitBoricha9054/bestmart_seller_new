import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BkashScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;

  BkashScreen(
      {Key? key,
      this.amount = 0.00,
      this.payment_type = "",
      this.payment_method_key = ""})
      : super(key: key);

  @override
  _BkashScreenState createState() => _BkashScreenState();
}

class _BkashScreenState extends State<BkashScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;
  String _initial_url = "";
  bool _initial_url_fetched = false;

  late WebViewController _webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initializeController();
    // on cart payment need proper order id
    getSetInitialUrl();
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
            if (url.contains("/bkash/api/success")) {
              getData();
            } else if (url.contains("/bkash/api/fail")) {
              ToastComponent.showDialog("Payment cancelled",
                  context: context,
                  gravity: Toast.center, duration: Toast.lengthLong);
              Navigator.of(context).pop();
            }
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.contains("/bkash/api/success")) {
              getData();
            } else if (request.url.contains("/bkash/api/fail")) {
              ToastComponent.showDialog("Payment cancelled",
                  context: context,
                  gravity: Toast.center, duration: Toast.lengthLong);
              Navigator.of(context).pop();
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  getSetInitialUrl() async {
    var bkashUrlResponse = await PaymentRepository().getBkashBeginResponse(
        payment_type: widget.payment_type,
        combined_order_id: _combined_order_id,
        amount: widget.amount);

    if (bkashUrlResponse.result == false) {
      ToastComponent.showDialog(bkashUrlResponse.message ?? '',
          context: context,
          gravity: Toast.center, duration: Toast.lengthLong);
      Navigator.of(context).pop();
      return;
    }

    _initial_url = bkashUrlResponse.url ?? '';
    _initial_url_fetched = true;

    setState(() {});

    print(_initial_url);
    print(_initial_url_fetched);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context),
      body: buildBody(),
    );
  }

  void getData() async {
    var payment_details = '';
    try {
      String data = await _webViewController
          .runJavaScriptReturningResult("document.body.innerText")
          .toString();
      var decodedJSON = jsonDecode(data);
      Map<String, dynamic> responseJSON = decodedJSON as Map<String, dynamic>;

      if (responseJSON["result"] == false) {
        ToastComponent.showDialog(responseJSON["message"],
            context: context,
            duration: Toast.lengthLong, gravity: Toast.center);
        Navigator.pop(context);
      } else if (responseJSON["result"] == true) {
        payment_details = responseJSON['payment_details'];
        onPaymentSuccess(payment_details);
      }
    } catch (e) {
      print("Error parsing JSON: $e");
      // Handle error parsing JSON or other exceptions
    }
  }

  onPaymentSuccess(payment_details) async {
    var bkashPaymentProcessResponse = await PaymentRepository()
        .getBkashPaymentProcessResponse(
            payment_type: widget.payment_type,
            amount: widget.amount,
            combined_order_id: _combined_order_id,
            payment_details: payment_details);

    if (bkashPaymentProcessResponse.result == false) {
      ToastComponent.showDialog(bkashPaymentProcessResponse.message ?? '',
          context: context,
          duration: Toast.lengthLong, gravity: Toast.center);
      Navigator.pop(context);
      return;
    }

    ToastComponent.showDialog(bkashPaymentProcessResponse.message ?? '',
        context: context,
        duration: Toast.lengthLong, gravity: Toast.center);
    Navigator.pop(context);
  }

  buildBody() {
    if (_initial_url_fetched == false) {
      return Container(
        child: Center(
          child: Text(
              LangText(context: context).getLocal().bkash_screen_fetching_bkash_url),
        ),
      );
    } else {
      return SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: WebViewWidget(
            controller: _webViewController,
          ),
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
        LangText(context: context).getLocal().bkash_screen_pay_with_bkash,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}
