import 'dart:async';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:flutter/material.dart';



class Loading{
  static BuildContext? _buildContext; // Initialize with null
  static BuildContext? _context; // Initialize with null


  static setInstance(BuildContext context){
    _buildContext= context;
  }

  static getInstance()=>Loading._buildContext;

  Future show()async{

    return showDialog(
      context: Loading._buildContext!,
      builder: (BuildContext context) {
        Loading._context=context;
        return  AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                const SizedBox(
                  width: 10,
                ),
                Text(LangText(context: context).getLocal().common_loading),
              ],
            ));
      },);
  }

  hide(){
    Navigator.of(Loading._context!).pop();
  }




  static Widget bottomLoading(bool value){
    return value? Container(
      alignment: Alignment.center,
      child: SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator()),
    ):SizedBox(height: 5,width: 5,);
  }

}