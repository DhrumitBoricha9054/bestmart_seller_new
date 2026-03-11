// To parse this JSON data, do
//
//     final couponListResponse = couponListResponseFromJson(jsonString);

import 'dart:convert';

CouponListResponse couponListResponseFromJson(String str) => CouponListResponse.fromJson(json.decode(str));

String couponListResponseToJson(CouponListResponse data) => json.encode(data.toJson());

class CouponListResponse {
  List<Coupon>? data;

  CouponListResponse({
    this.data,
  });

  factory CouponListResponse.fromJson(Map<String, dynamic> json) {
    return CouponListResponse(
      data: json['data'] != null
          ? List<Coupon>.from(json['data'].map((x) => Coupon.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (data != null) {
      json['data'] = List<dynamic>.from(data!.map((x) => x.toJson()));
    }
    return json;
  }
}

class Coupon {
  Coupon({
    this.id,
    this.type,
    this.code,
    this.discount,
    this.discountType,
    this.startDate,
    this.endDate,
  });

  int? id;
  String? type;
  String? code;
  var discount;
  String? discountType;
  String? startDate;
  String? endDate;

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
    id: json["id"],
    type: json["type"],
    code: json["code"],
    discount: json["discount"],
    discountType: json["discount_type"],
    startDate: json["start_date"],
    endDate: json["end_date"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "code": code,
    "discount": discount,
    "discount_type": discountType,
    "start_date": startDate,
    "end_date": endDate,
  };
}
