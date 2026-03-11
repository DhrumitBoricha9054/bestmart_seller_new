// To parse this JSON data, do
//
//     final offerCreateResponse = offerCreateResponseFromJson(jsonString);

import 'dart:convert';

OfferCreateResponse offerCreateResponseFromJson(String str) =>
    OfferCreateResponse.fromJson(json.decode(str));

String offerCreateResponseToJson(OfferCreateResponse data) =>
    json.encode(data.toJson());

class OfferCreateResponse {
  OfferCreateResponse({
    this.result,
    this.message,
  });

  bool? result;
  var message;

  factory OfferCreateResponse.fromJson(Map<String, dynamic> json) =>
      OfferCreateResponse(
        result: json["result"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "message": message,
      };
}

