class NotificationsResponse {
  NotificationsResponse({
    required this.categories,
    this.success,
    this.status,
    this.unReadCount,
  });

  List<NotificationDetails> categories;
  bool? success;
  int? status;
  int? unReadCount;

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) =>
      NotificationsResponse(
        categories: List<NotificationDetails>.from(
            json["data"].map((x) => NotificationDetails.fromJson(x))),
        success: json["success"],
        status: json["status"],
        unReadCount: json["unReadCount"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(categories.map((x) => x.toJson())),
        "success": success,
        "status": status,
        "unReadCount": unReadCount,
      };
}

class NotificationDetails {
  NotificationDetails(
      {this.id,
      this.title,
      this.message,
      this.notificationType,
      this.isRead,
      this.createdDate,
      this.thumbnailImage,
      required this.images});

  int? id;
  String? title;
  String? message;
  String? notificationType;
  String? createdDate;
  String? thumbnailImage;
  List<dynamic> images;
  int? isRead;

  factory NotificationDetails.fromJson(Map<String, dynamic> json) =>
      NotificationDetails(
        id: json["id"],
        title: json["title"],
        message: json["message"],
        notificationType: json["notificationType"],
        isRead: json["is_read"],
        createdDate: json["created_at"],
        thumbnailImage: json["thumbnail_image"],
        images: json["images"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "message": message,
        "notificationType": notificationType,
        "isRead": isRead,
        "createDate": createdDate,
        "thumbnailImage": thumbnailImage,
        "images": images,
      };
}
