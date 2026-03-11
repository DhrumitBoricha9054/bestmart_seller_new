// To parse this JSON data, do
//
//     final productsResponse = productsResponseFromJson(jsonString);

import 'dart:convert';

ProductsResponse productsResponseFromJson(String str) => ProductsResponse.fromJson(json.decode(str));

String productsResponseToJson(ProductsResponse data) => json.encode(data.toJson());

class ProductsResponse {
  ProductsResponse({
    this.data,
    this.links,
    this.meta,
  });

  List<Product>? data;
  Links? links;
  Meta? meta;

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      data: json["data"] != null
          ? List<Product>.from(json["data"].map((x) => Product.fromJson(x)))
          : null,
      links: json["links"] != null ? Links.fromJson(json["links"]) : null,
      meta: json["meta"] != null ? Meta.fromJson(json["meta"]) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "data": data != null ? List<dynamic>.from(data!.map((x) => x.toJson())) : null,
    "links": links != null ? links!.toJson() : null,
    "meta": meta != null ? meta!.toJson() : null,
  };
}

class Product {
  Product({
    this.id,
    this.name,
    this.thumbnailImg,
    this.price,
    this.status,
    this.category,
    this.featured,
    this.quantity,
    this.isAskPrice
  });

  var id;
  String? name;
  String? thumbnailImg;
  String? price;
  var status;
  String? category;
  var featured;
  var quantity;
  String? isAskPrice;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    thumbnailImg: json["thumbnail_img"],
    price: json["price"],
    status: json["status"],
    category: json["category"],
    featured: json["featured"],
    quantity: json["current_stock"],
    isAskPrice : json["ask_for_price"].toString()
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "thumbnail_img": thumbnailImg,
    "price": price,
    "status": status,
    "category": category,
    "featured": featured,
    "current_stock": quantity,
    "ask_for_price": isAskPrice,
  };
}

class Links {
  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  String? first;
  String? last;
  dynamic prev;
  String? next;

  factory Links.fromJson(Map<String, dynamic> json) => Links(
    first: json["first"],
    last: json["last"],
    prev: json["prev"],
    next: json["next"],
  );

  Map<String, dynamic> toJson() => {
    "first": first,
    "last": last,
    "prev": prev,
    "next": next,
  };
}

class Meta {
  Meta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  int? currentPage;
  int? from;
  int? lastPage;
  List<Link>? links; // Nullable list
  String? path;
  int? perPage;
  int? to;
  int? total;

  factory Meta.fromJson(Map<String, dynamic> json) {
    // Check if json["links"] is not null and is a List
    var linksList = json["links"];
    List<Link>? parsedLinks = linksList != null
        ? List<Link>.from(linksList.map((x) => Link.fromJson(x)))
        : null;

    return Meta(
      currentPage: json["current_page"],
      from: json["from"],
      lastPage: json["last_page"],
      links: parsedLinks, // Assign parsedLinks to links
      path: json["path"],
      perPage: json["per_page"],
      to: json["to"],
      total: json["total"],
    );
  }

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "from": from,
    "last_page": lastPage,
    "links": links != null ? List<dynamic>.from(links!.map((x) => x.toJson())) : null,
    "path": path,
    "per_page": perPage,
    "to": to,
    "total": total,
  };
}


class Link {
  Link({
    this.url,
    this.label,
    this.active,
  });

  String? url;
  String? label;
  bool? active;

  factory Link.fromJson(Map<String, dynamic> json) => Link(
    url: json["url"] == null ? null : json["url"],
    label: json["label"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "url": url == null ? null : url,
    "label": label,
    "active": active,
  };
}
