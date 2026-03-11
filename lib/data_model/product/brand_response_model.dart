// To parse this JSON data, do
//
//     final brandResponse = brandResponseFromJson(jsonString);

import 'dart:convert';

BrandResponse brandResponseFromJson(String str) =>
    BrandResponse.fromJson(json.decode(str));

String brandResponseToJson(BrandResponse data) => json.encode(data.toJson());

class BrandResponse {
  BrandResponse({
    this.data,
  });

  List<Brand>? data;

  factory BrandResponse.fromJson(Map<String, dynamic> json) => BrandResponse(
        data: json['data'] != null
            ? List<Brand>.from(json["data"].map((x) => Brand.fromJson(x)))
            : null,
      );

  Map<String, dynamic> toJson() => {
        "data": data != null
            ? List<dynamic>.from(data!.map((x) => x.toJson()))
            : null,
      };
}

class Brand {
  Brand({
    this.id,
    this.name,
    this.icon,
  });

  int? id;
  String? name;
  String? icon;

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "icon": icon,
      };
}
