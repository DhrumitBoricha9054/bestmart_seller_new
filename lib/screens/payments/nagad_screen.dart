import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/l10n/app_localizations.dart';
import 'package:webview_flutter/webview_flutter.dart';


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NagadScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;

  NagadScreen(
      {Key? key,
        this.amount = 0.00,
        this.payment_type = "",
        this.payment_method_key = ""})
      : super(key: key);

  @override
  _NagadScreenState createState() => _NagadScreenState();
}

class _NagadScreenState extends State<NagadScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;
  String _initial_url = "";
  bool _initial_url_fetched = false;

  late WebViewController _webViewController;

  @override
  void initState() {
    super.initState();
    initializeController();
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
          onPageFinished: (url) {
            if (url.contains("/nagad/verify/") ||
                url.contains('/check-out/confirm-payment/')) {
              getData();
            } else {
              if (url.contains('confirm-payment')) {
                print('yessssssss');
              } else {
                print('nooooooooo');
              }
            }
          },
          onWebResourceError: (WebResourceError error) {},
        ),
      );
  }


  getSetInitialUrl() async {
    var nagadUrlResponse = await PaymentRepository().getBkashBeginResponse(
        payment_type: widget.payment_type,
        combined_order_id: _combined_order_id,
        amount: widget.amount);

    if (nagadUrlResponse.result == false) {
      ToastComponent.showDialog(nagadUrlResponse.message ?? '',
          context: context,
          gravity: Toast.center, duration: Toast.lengthLong);
      Navigator.of(context).pop();
      return;
    }

    _initial_url = nagadUrlResponse.url ?? '';
    _initial_url_fetched = true;

    setState(() {});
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
      final result = await _webViewController.runJavaScriptReturningResult("document.body.innerText");
      String data = result.toString();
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
      print("Error evaluating JavaScript: $e");
    }
  }

  onPaymentSuccess(payment_details) async {
    var nagadPaymentProcessResponse = await PaymentRepository().getNagadPaymentProcessResponse(
      payment_type: widget.payment_type,
      amount: widget.amount,
      combined_order_id: _combined_order_id,
      payment_details: payment_details,
    );

    if (nagadPaymentProcessResponse.result == false) {
      ToastComponent.showDialog(nagadPaymentProcessResponse.message ?? '',
          context: context,
          duration: Toast.lengthLong, gravity: Toast.center);
      Navigator.pop(context);
      return;
    }

    ToastComponent.showDialog(nagadPaymentProcessResponse.message ?? '',
        context: context,
        duration: Toast.lengthLong, gravity: Toast.center);
    Navigator.pop(context);
  }

  Widget buildBody() {
    if (_initial_url_fetched == false) {
      return Container(
        child: Center(
          child: Text("Fetching Nagad URL..."),
        ),
      );
    } else {
      return SizedBox.expand(
        child: WebViewWidget(
          controller: _webViewController,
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
        "Pay with Nagad",
        style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}


// class NagadScreen extends StatefulWidget {
//   double amount;
//   String payment_type;
//   String payment_method_key;
//
//   NagadScreen(
//       {Key? key,
//       this.amount = 0.00,
//       this.payment_type = "",
//       this.payment_method_key = ""})
//       : super(key: key);
//
//   @override
//   _NagadScreenState createState() => _NagadScreenState();
// }
//
// class _NagadScreenState extends State<NagadScreen> {
//   int _combined_order_id = 0;
//   bool _order_init = false;
//   String _initial_url = "";
//   bool _initial_url_fetched = false;
//
//   WebViewController? _webViewController;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     // on cart payment need proper order id
//     getSetInitialUrl();
//   }
//
//   getSetInitialUrl() async {
//     var nagadUrlResponse = await PaymentRepository().getBkashBeginResponse(
//         payment_type: widget.payment_type,
//         combined_order_id: _combined_order_id,
//         amount: widget.amount);
//
//     if (nagadUrlResponse.result == false) {
//       ToastComponent.showDialog(nagadUrlResponse.message ?? '',
//           gravity: Toast.center, duration: Toast.lengthLong);
//       Navigator.of(context).pop();
//       return;
//     }
//
//     _initial_url = nagadUrlResponse.url ?? '';
//     _initial_url_fetched = true;
//
//     setState(() {});
//
//     //print(_initial_url);
//     //print(_initial_url_fetched);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: buildAppBar(context),
//       body: buildBody(),
//     );
//   }
//
//   void getData() {
//     var payment_details = '';
//     _webViewController
//         .evaluateJavascript("document.body.innerText")
//         .then((data) {
//       var decodedJSON = jsonDecode(data);
//       Map<String, dynamic> responseJSON = jsonDecode(decodedJSON);
//       print(data.toString());
//       if (responseJSON["result"] == false) {
//         ToastComponent.showDialog(responseJSON["message"],
//             duration: Toast.lengthLong, gravity: Toast.center);
//         Navigator.pop(context);
//       } else if (responseJSON["result"] == true) {
//         payment_details = responseJSON['payment_details'];
//         onPaymentSuccess(payment_details);
//       }
//     });
//   }
//
//   onPaymentSuccess(payment_details) async {
//     var nagadPaymentProcessResponse = await PaymentRepository()
//         .getNagadPaymentProcessResponse(
//             payment_type: widget.payment_type,
//             amount: widget.amount,
//             combined_order_id: _combined_order_id,
//             payment_details: payment_details);
//
//     if (nagadPaymentProcessResponse.result == false) {
//       ToastComponent.showDialog(nagadPaymentProcessResponse.message ?? '',
//           duration: Toast.lengthLong, gravity: Toast.center);
//       Navigator.pop(context);
//       return;
//     }
//
//     ToastComponent.showDialog(nagadPaymentProcessResponse.message ?? '',
//         duration: Toast.lengthLong, gravity: Toast.center);
//     Navigator.pop(context);
//   }
//
//   buildBody() {
//     if (_initial_url_fetched == false) {
//       return Container(
//         child: Center(
//           child: Text(
//               AppLocalizations.of(context)!.nagad_screen_fetching_nagad_url),
//         ),
//       );
//     } else {
//       return SingleChildScrollView(
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           child: WebView(
//             debuggingEnabled: false,
//             javascriptMode: JavascriptMode.unrestricted,
//             onWebViewCreated: (controller) {
//               _webViewController = controller;
//               _webViewController.loadUrl(_initial_url);
//             },
//             onWebResourceError: (error) {},
//             onPageFinished: (page) {
//               //print(page.toString());
//
//               if (page.contains("/nagad/verify/") ||
//                   page.contains('/check-out/confirm-payment/')) {
//                 getData();
//               } else {
//                 if (page.contains('confirm-payment')) {
//                   print('yessssssss');
//                 } else {
//                   print('nooooooooo');
//                 }
//               }
//             },
//           ),
//         ),
//       );
//     }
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
//         AppLocalizations.of(context)!.nagad_screen_pay_with_nagad,
//         style: TextStyle(fontSize: 16, color: MyTheme.app_accent_color),
//       ),
//       elevation: 0.0,
//       titleSpacing: 0,
//     );
//   }
// }
