import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StripeScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;
  String? refferalCode;

  StripeScreen(
      {Key? key,
      this.amount = 0.00,
      this.payment_type = "",
      this.payment_method_key = "",
      this.refferalCode})
      : super(key: key);

  @override
  _StripeScreenState createState() => _StripeScreenState();
}

class _StripeScreenState extends State<StripeScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;

  WebViewController? _webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (widget.payment_type == "cart_payment") {
      //createOrder();
    }
    initializeController();
  }

  // createOrder() async {
  //   var orderCreateResponse = await PaymentRepository()
  //       .getOrderCreateResponse(widget.payment_method_key);
  //
  //   if (orderCreateResponse.result == false) {
  //     ToastComponent.showDialog(orderCreateResponse.message, context,
  //         gravity: Toast.center, duration: Toast.lengthLong);
  //     Navigator.of(context).pop();
  //     return;
  //   }
  //
  //   _combined_order_id = orderCreateResponse.combined_order_id;
  //   _order_init = true;
  //   setState(() {});
  // }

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

  // void getData() {
  //   _webViewController
  //       .evaluateJavascript("document.body.innerText")
  //       .then((data) {
  //     var decodedJSON = jsonDecode(data);
  //     Map<String, dynamic> responseJSON = jsonDecode(decodedJSON);
  //     //print(data.toString());
  //     if (responseJSON["result"] == false) {
  //       ToastComponent.showDialog(responseJSON["message"],
  //           duration: Toast.lengthLong, gravity: Toast.center);
  //       Navigator.pop(context);
  //     } else if (responseJSON["result"] == true) {
  //       ToastComponent.showDialog(responseJSON["message"],
  //           duration: Toast.lengthLong, gravity: Toast.center);
  //       if (widget.payment_type == "cart_payment") {
  //         Navigator.push(context, MaterialPageRoute(builder: (context) {
  //           //return OrderList(from_checkout: true);
  //         }));
  //       } else if (widget.payment_type == "wallet_payment") {
  //         Navigator.push(context, MaterialPageRoute(builder: (context) {
  //          // return Wallet(from_recharge: true);
  //         }));
  //       }
  //     }
  //   });
  // }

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
        "${AppConfig.BASE_URL}/stripe?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";

    if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
      initial_url = initial_url + "&referral_code=${widget.refferalCode}";
    }
    debugPrint(initial_url);

    _webViewController?.loadRequest(Uri.parse(initial_url));
  }

  void getData() {
    _webViewController
        ?.runJavaScriptReturningResult("document.body.innerText")
        .then((data) {
      if (data != null) {
        try {
          var decodedJSON = jsonDecode(data.toString());
          Map<String, dynamic> responseJSON = jsonDecode(decodedJSON);

          if (responseJSON["result"] == false) {
            ToastComponent.showDialog(responseJSON["message"],
                context: context,
                duration: Toast.lengthLong, gravity: Toast.center);
            Navigator.pop(context);
          } else if (responseJSON["result"] == true) {
            ToastComponent.showDialog(responseJSON["message"],
                context: context,
                duration: Toast.lengthLong, gravity: Toast.center);
            if (widget.payment_type == "cart_payment") {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                //return OrderList(from_checkout: true);
                return SizedBox();
              }));
            } else if (widget.payment_type == "wallet_payment") {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                // return Wallet(from_recharge: true);
                return SizedBox();
              }));
            }
          }
        } catch (e) {
          print("Error parsing payment response: $e");
        }
      } else {
        print("Error: data is null after running JavaScript");
      }
    }).catchError((error) {
      print("Error in running JavaScript: $error");
    });
  }

  buildBody() {
    String initial_url =
        "${AppConfig.BASE_URL}/stripe?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${seller_id.$}";

    if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
      initial_url = initial_url + "&referral_code=${widget.refferalCode}";
    }

    debugPrint("" + initial_url);

    if (_order_init == false &&
        _combined_order_id == 0 &&
        widget.payment_type == "cart_payment") {
      return Container(
        child: Center(
          child: Text(LangText(context: context).getLocal().common_date),
        ),
      );
    } else {
      return SingleChildScrollView(
        child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: WebViewWidget(
              controller: _webViewController ?? WebViewController(),
            )
            //   WebView(
            //   debuggingEnabled: false,
            //   javascriptMode: JavascriptMode.unrestricted,
            //   onWebViewCreated: (controller) {
            //     _webViewController = controller;
            //     _webViewController.loadUrl(initial_url);
            //   },
            //   onWebResourceError: (error) {},
            //   onPageFinished: (page) {
            //     //print(page.toString());
            //
            //     if (page.contains("/stripe/success")) {
            //       getData();
            //     } else if (page.contains("/stripe/cancel")) {
            //       ToastComponent.showDialog(
            //           AppLocalizations.of(context)!.common_payment_cancelled,
            //
            //           gravity: Toast.center,
            //           duration: Toast.lengthLong);
            //       Navigator.of(context).pop();
            //       return;
            //     }
            //   },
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
        LangText(context: context).getLocal().stripe_screen_pay_with_stripe,
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}
