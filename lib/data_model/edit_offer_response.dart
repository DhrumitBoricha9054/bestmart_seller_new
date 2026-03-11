// To parse this JSON data, do
//
//     final editOfferResponse = editOfferResponseFromJson(jsonString);

import 'dart:convert';

EditOfferResponse editOfferResponseFromJson(String str) =>
    EditOfferResponse.fromJson(json.decode(str));

String editOfferResponseToJson(EditOfferResponse data) =>
    json.encode(data.toJson());

class EditOfferResponse {
  EditOfferResponse({
    this.data,
  });

  OfferData? data;

  factory EditOfferResponse.fromJson(Map<String, dynamic> json) =>
      EditOfferResponse(
        data: json["data"] != null ? OfferData.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "data": data != null ? data!.toJson() : null,
      };
}

class OfferData {
  OfferData({
    this.id,
    this.title,
    this.description,
    this.startDate,
    this.endDate,
    this.youtubeShortsLink,
    this.youtubeShortsDescription,
  });

  int? id;
  String? title;
  String? description;
  String? startDate;
  String? endDate;
  String? youtubeShortsLink;
  String? youtubeShortsDescription;

  factory OfferData.fromJson(Map<String, dynamic> json) => OfferData(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        startDate: json["start_date"],
        endDate: json["end_date"],
        youtubeShortsLink: json["youtube_shorts_link"],
        youtubeShortsDescription: json["youtube_shorts_description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "start_date": startDate,
        "end_date": endDate,
        "youtube_shorts_link": youtubeShortsLink,
        "youtube_shorts_description": youtubeShortsDescription,
      };
}

