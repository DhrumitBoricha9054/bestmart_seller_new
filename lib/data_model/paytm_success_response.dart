// To parse this JSON data, do
//
//     final razorpayPaymentSuccessResponse = razorpayPaymentSuccessResponseFromJson(jsonString);

import 'dart:convert';

PaytmPaymentSuccessResponse paytmPaymentSuccessResponseFromJson(String str) => PaytmPaymentSuccessResponse.fromJson(json.decode(str));

String paytmPaymentSuccessResponseToJson(PaytmPaymentSuccessResponse data) => json.encode(data.toJson());

class PaytmPaymentSuccessResponse {
  PaytmPaymentSuccessResponse({
    this.result,
    this.message,
  });

  bool? result;
  String? message;

  factory PaytmPaymentSuccessResponse.fromJson(Map<String, dynamic> json) => PaytmPaymentSuccessResponse(
    result: json["result"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "result": result,
    "message": message,
  };
}