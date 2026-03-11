import 'dart:convert';

AddressUpdateMaster addressUpdateMasterFromJson(String str) =>
    AddressUpdateMaster.fromJson(json.decode(str));

String addressUpdateMasterToJson(AddressUpdateMaster data) =>
    json.encode(data.toJson());

class AddressUpdateMaster {
  bool? success;
  String? message;

  AddressUpdateMaster({this.success, this.message});

  AddressUpdateMaster.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    return data;
  }
}
