import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:flutter/material.dart';

class Buttons {
  BuildContext context;

  Buttons({required this.context});

  Widget generaleBtn(dynamic onPress, Widget child,{required Alignment alignment,padding=EdgeInsets.zero}) {
    return Container(
      constraints: BoxConstraints(minHeight: 0,minWidth:0 ),
      child: TextButton(
        onPressed: onPress,

        style: TextButton.styleFrom(

          foregroundColor: MyTheme.black, alignment: alignment,
            padding: padding, elevation: 0.0),
        child: child,
      ),
    );
  }
}
