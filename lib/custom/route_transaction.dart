import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTransaction {
  BuildContext context;

  MyTransaction({required this.context});

  Future<bool> push(Widget route) async {
    // Navigate to the new screen using Navigator
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => route),
    );

    return true; // Assuming navigation succeeds, return true
  }
}
