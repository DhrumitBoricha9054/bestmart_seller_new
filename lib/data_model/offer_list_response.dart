// To parse this JSON data, do
//
//     final offerListResponse = offerListResponseFromJson(jsonString);

import 'dart:convert';

OfferListResponse offerListResponseFromJson(String str) =>
    OfferListResponse.fromJson(json.decode(str));

String offerListResponseToJson(OfferListResponse data) =>
    json.encode(data.toJson());

class OfferListResponse {
  List<Offer>? data;

  OfferListResponse({
    this.data,
  });

  factory OfferListResponse.fromJson(Map<String, dynamic> json) {
    return OfferListResponse(
      data: json['data'] != null
          ? List<Offer>.from(json['data'].map((x) => Offer.fromJson(x)))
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

class Offer {
  Offer({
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

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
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

