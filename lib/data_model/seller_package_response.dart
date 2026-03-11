// To parse this JSON data, do
//
//     final sellerPackageResponse = sellerPackageResponseFromJson(jsonString);

import 'dart:convert';

SellerPackageResponse sellerPackageResponseFromJson(String str) => SellerPackageResponse.fromJson(json.decode(str));

String sellerPackageResponseToJson(SellerPackageResponse data) => json.encode(data.toJson());

class SellerPackageResponse {
  SellerPackageResponse({
    this.data,
  });

  List<Package>? data;

  factory SellerPackageResponse.fromJson(Map<String, dynamic> json) {
    // Check if json["data"] is not null and is a List
    var dataList = json["data"];
    List<Package>? parsedData = dataList != null
        ? List<Package>.from(dataList.map((x) => Package.fromJson(x)))
        : null;

    return SellerPackageResponse(data: parsedData);
  }

  Map<String, dynamic> toJson() => {
    "data": data != null ? List<dynamic>.from(data!.map((x) => x.toJson())) : null,
  };
}

class Package {
  Package({
    this.id,
    this.name,
    this.logo,
    this.productUploadLimit,
    this.amount,
    this.price,
    this.duration,
    this.isSubscibed,
  });

  int? id;
  String? name;
  String? logo;
  int? productUploadLimit;
  String? amount;
  String? price;
  int? duration;
  bool? isSubscibed;

  factory Package.fromJson(Map<String, dynamic> json) => Package(
    id: json["id"],
    name: json["name"],
    logo: json["logo"],
    productUploadLimit: json["product_upload_limit"],
    amount: json["amount"],
    price: json["price"].toString(),
    duration: json["duration"],
    isSubscibed: json["isSubscribed"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "logo": logo,
    "product_upload_limit": productUploadLimit,
    "amount": amount,
    "price": price,
    "duration": duration,
    "isSubscribed": isSubscibed,
  };
}
