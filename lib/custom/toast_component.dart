import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';

class ToastComponent {
  static void showDialog(
      String msg, {
        int duration = 0,
        int gravity = 0,
        TextStyle textStyle = const TextStyle(color: MyTheme.font_grey),
        Color backgroundColor = const Color.fromRGBO(239, 239, 239, .9),
        required BuildContext context
      }) {
    ToastContext().init(context);
    Toast.show(
      msg,
      duration: duration != 0 ? duration : Toast.lengthLong,
      gravity: gravity != 0 ? gravity : Toast.bottom,
      backgroundColor: backgroundColor,
      textStyle: textStyle,
      border: Border(
        top: BorderSide(
          color: Color.fromRGBO(203, 209, 209, 1),
        ),
        bottom: BorderSide(
          color: Color.fromRGBO(203, 209, 209, 1),
        ),
        right: BorderSide(
          color: Color.fromRGBO(203, 209, 209, 1),
        ),
        left: BorderSide(
          color: Color.fromRGBO(203, 209, 209, 1),
        ),
      ),
      backgroundRadius: 6,
    );
  }
}
