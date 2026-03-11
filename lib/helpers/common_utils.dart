import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';

class CommonUtils {
  static int totalUnRead = 0;

  static void printf(dynamic message) {
    if (kDebugMode) {
      print(message);
    }
  }

  static Widget getBottomProgress(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      width: MediaQuery.of(context).size.width,
      height: 40.0,
      child: Center(
          child: CircularProgressIndicator(
        color: MyTheme.app_accent_color,
        strokeWidth: 1,
      )),
    );
  }

  static void openUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url));
    } catch (error) {
      print("Failed to launch url: $error");
      // Handle the error as needed, maybe show a message or log it
    }
  }

  static void showToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: MyTheme.app_accent_color,
        textStyle: TextStyle(color: Colors.white));
  }

  static void showRedToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: Colors.red,
        duration: 3,
        backgroundRadius: 2.0,
        textStyle: TextStyle(color: Colors.white));
  }

  static void showGreenToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: Colors.green,
        textStyle: TextStyle(color: Colors.white));
  }

  static bool isTablate(BuildContext context) {
    var shortestSide = MediaQuery.of(context).size.shortestSide;
    final bool isTab = shortestSide > 600;
    return isTab;
  }

  // static bool isValidEmail(String email) {
  //   bool emailValid = RegExp(
  //       r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+$")
  //       .hasMatch(email);
  //
  //   return emailValid;
  // }

  static bool isValidEmail(String email) {
    bool emailValid = RegExp(
        r"^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
    ).hasMatch(email);

    return emailValid;
  }

  static bool isValidMobile(String value) {
    String patttern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = new RegExp(patttern);
    if (value.length == 0) {
      return false;
    } else if (!regExp.hasMatch(value)) {
      return false;
    }
    return true;
  }
}
