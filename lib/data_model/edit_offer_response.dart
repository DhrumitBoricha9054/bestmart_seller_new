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

  factory OfferData.fromJson(Map<String, dynamic> json) => OfferData(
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
