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
    this.videoUrl,
    this.thumbnailUrl,
    this.views,
    this.likesCount,
    this.commentsCount,
    this.shareUrl,
    this.shareToken,
  });

  int? id;
  String? title;
  String? description;
  String? videoUrl;
  String? thumbnailUrl;
  int? views;
  int? likesCount;
  int? commentsCount;
  String? shareUrl;
  String? shareToken;

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        videoUrl: json["video_url"],
        thumbnailUrl: json["thumbnail_url"],
        views: json["views"],
        likesCount: json["likes_count"],
        commentsCount: json["comments_count"],
        shareUrl: json["share_url"],
        shareToken: json["share_token"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "video_url": videoUrl,
        "thumbnail_url": thumbnailUrl,
        "views": views,
        "likes_count": likesCount,
        "comments_count": commentsCount,
        "share_url": shareUrl,
        "share_token": shareToken,
      };
}
