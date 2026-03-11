// To parse this JSON data, do
//
//     final attributeResponse = attributeResponseFromJson(jsonString);

import 'dart:convert';

AttributeResponse attributeResponseFromJson(String str) =>
    AttributeResponse.fromJson(json.decode(str));

String attributeResponseToJson(AttributeResponse data) =>
    json.encode(data.toJson());

class AttributeResponse {
  AttributeResponse({
    this.data,
  });

  List<Attribute>? data;

  factory AttributeResponse.fromJson(Map<String, dynamic> json) =>
      AttributeResponse(
        data: json['data'] != null
            ? List<Attribute>.from(
            json["data"].map((x) => Attribute.fromJson(x)))
            : null,
      );

  Map<String, dynamic> toJson() => {
    "data": data != null
        ? List<dynamic>.from(data!.map((x) => x.toJson()))
        : null,
  };
}

class Attribute {
  Attribute({
    this.id,
    this.name,
    this.values,
  });

  int? id;
  String? name;
  List<Value>? values;

  factory Attribute.fromJson(Map<String, dynamic> json) => Attribute(
    id: json["id"],
    name: json["name"],
    values: json['values'] != null
        ? List<Value>.from(json["values"].map((x) => Value.fromJson(x)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "values": values != null
        ? List<dynamic>.from(values!.map((x) => x.toJson()))
        : null,
  };
}

class Value {
  Value({
    this.id,
    this.attributeId,
    this.value,
    this.colorCode,
    this.createdAt,
    this.updatedAt,
  });

  int? id;
  int? attributeId;
  String? value;
  dynamic colorCode;
  DateTime? createdAt;
  DateTime? updatedAt;

  factory Value.fromJson(Map<String, dynamic> json) => Value(
    id: json["id"],
    attributeId: json["attribute_id"],
    value: json["value"],
    colorCode: json["color_code"],
    createdAt: json["created_at"] != null
        ? DateTime.parse(json["created_at"])
        : null,
    updatedAt: json["updated_at"] != null
        ? DateTime.parse(json["updated_at"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "attribute_id": attributeId,
    "value": value,
    "color_code": colorCode,
    "created_at": createdAt != null ? createdAt!.toIso8601String() : null,
    "updated_at": updatedAt != null ? updatedAt!.toIso8601String() : null,
  };
}

