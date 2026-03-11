// To parse this JSON data, do
//
//     final ChatListResponse = ChatListResponseFromJson(jsonString);

import 'dart:convert';

ChatListResponse chatListResponseFromJson(String str) =>
    ChatListResponse.fromJson(json.decode(str));

String chatListResponseToJson(ChatListResponse data) =>
    json.encode(data.toJson());

class ChatListResponse {
  List<Chat>? data;

  ChatListResponse({
    this.data,
  });

  factory ChatListResponse.fromJson(Map<String, dynamic> json) {
    return ChatListResponse(
      data: json['data'] != null
          ? List<Chat>.from(json['data'].map((x) => Chat.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'data':
          this.data != null ? this.data!.map((x) => x.toJson()).toList() : null,
    };
    return data;
  }
}

class Chat {
  Chat({
    this.id,
    this.image,
    this.name,
    this.title,
  });

  int? id;
  String? image;
  String? name;
  String? title;

  factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        id: json["id"],
        image: json["image"],
        name: json["name"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "name": name,
        "title": title,
      };
}
