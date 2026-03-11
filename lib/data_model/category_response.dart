// To parse this JSON data, do
//
//     final categoryResponse = categoryResponseFromJson(jsonString);
//https://app.quicktype.io/
import 'dart:convert';

CategoryResponse categoryResponseFromJson(String str) => CategoryResponse.fromJson(json.decode(str));

String categoryResponseToJson(CategoryResponse data) => json.encode(data.toJson());

class CategoryResponse {
  List<Category>? categories;
  bool? success;
  var status;

  CategoryResponse({
    this.categories,
    this.success,
    this.status,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      categories: json['data'] != null
          ? List<Category>.from(json['data'].map((x) => Category.fromJson(x)))
          : null,
      success: json['success'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'success': success,
      'status': status,
    };
    if (categories != null) {
      data['data'] = categories!.map((x) => x.toJson()).toList();
    }
    return data;
  }
}

class Category {
  Category({
    this.id,
    this.name,
    this.banner,
    this.icon,
    this.number_of_children,
   // this.links,
  });

  int? id;
  String? name;
  String? banner;
  String? icon;
  int? number_of_children;
  //Links links;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    banner: json["banner"],
    icon: json["icon"],
    number_of_children: json["number_of_children"],
   // links: Links.fromJson(json["links"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "banner": banner,
    "icon": icon,
    "number_of_children": number_of_children,
   // "links": links.toJson(),
  };
}

class Links {
  Links({
    this.products,
    this.subCategories,
  });

  String? products;
  String? subCategories;

  factory Links.fromJson(Map<String, dynamic> json) => Links(
    products: json["products"],
    subCategories: json["sub_categories"],
  );

  Map<String, dynamic> toJson() => {
    "products": products,
    "sub_categories": subCategories,
  };
}
