// To parse this JSON data, do
//
//     final productEditResponse = productEditResponseFromJson(jsonString);

import 'dart:convert';

import 'package:active_ecommerce_seller_app/data_model/uploaded_file_list_response.dart';

ProductEditResponse productEditResponseFromJson(String str) =>
    ProductEditResponse.fromJson(json.decode(str));

String productEditResponseToJson(ProductEditResponse data) =>
    json.encode(data.toJson());

class ProductEditResponse {
  ProductEditResponse({
    this.data,
    this.result,
    this.status,
  });

  ProductInfo? data;
  bool? result;
  int? status;

  factory ProductEditResponse.fromJson(Map<String, dynamic> json) =>
      ProductEditResponse(
        data: ProductInfo.fromJson(json["data"]),
        result: json["result"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "data": data != null ? data!.toJson() : null,
        "result": result,
        "status": status,
      };
}

class ProductInfo {
  ProductInfo({
    this.id,
    this.lang,
    this.productName,
    this.productUnit,
    this.description,
    this.categoryId,
    this.brandId,
    this.photos,
    this.thumbnailImg,
    this.videoProvider,
    this.videoLink,
    this.tags,
    this.unitPrice,
    this.purchasePrice,
    this.variantProduct,
    this.attributes,
    this.choiceOptions,
    this.colors,
    this.variations,
    this.stocks,
    this.todaysDeal,
    this.published,
    this.approved,
    this.stockVisibilityState,
    this.cashOnDelivery,
    this.featured,
    this.sellerFeatured,
    this.refundable,
    this.currentStock,
    this.weight,
    this.minQty,
    this.lowStockQuantity,
    this.discount,
    this.discountType,
    this.discountStartDate,
    this.discountEndDate,
    this.tax,
    this.taxType,
    this.shippingType,
    this.shippingCost,
    this.isQuantityMultiplied,
    this.estShippingDays,
    this.numOfSale,
    this.metaTitle,
    this.metaDescription,
    this.metaImg,
    this.pdf,
    this.slug,
    this.rating,
    this.barcode,
    this.digital,
    this.auctionProduct,
    this.fileName,
    this.filePath,
    this.externalLink,
    this.externalLinkBtn,
    this.wholesaleProduct,
    this.createdAt,
    this.updatedAt,
  });

  int? id;
  String? lang;
  String? productName;
  String? productUnit;
  dynamic description;
  int? categoryId;
  dynamic brandId;
  Photos? photos;
  Photos? thumbnailImg;
  String? videoProvider;
  dynamic videoLink;
  String? tags;
  var unitPrice;
  dynamic purchasePrice;
  int? variantProduct;
  List<String>? attributes;
  List<ChoiceOption>? choiceOptions;
  List<String>? colors;
  dynamic variations;
  Stock? stocks;
  int? todaysDeal;
  int? published;
  int? approved;
  String? stockVisibilityState;
  int? cashOnDelivery;
  int? featured;
  int? sellerFeatured;
  int? refundable;
  int? currentStock;
  String? weight;
  int? minQty;
  int? lowStockQuantity;
  String? discount;
  String? discountType;
  var discountStartDate;
  var discountEndDate;
  List<Tax>? tax;
  dynamic taxType;
  String? shippingType;
  int? shippingCost;
  int? isQuantityMultiplied;
  dynamic estShippingDays;
  int? numOfSale;
  String? metaTitle;
  String? metaDescription;
  Photos? metaImg;
  Photos? pdf;
  String? slug;
  String? rating;
  dynamic barcode;
  int? digital;
  int? auctionProduct;
  dynamic fileName;
  dynamic filePath;
  dynamic externalLink;
  dynamic externalLinkBtn;
  int? wholesaleProduct;
  DateTime? createdAt;
  DateTime? updatedAt;

  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      id: json["id"],
      lang: json["lang"],
      productName: json["product_name"],
      productUnit: json["product_unit"],
      description: json["description"],
      categoryId: json["category_id"],
      brandId: json["brand_id"],
      photos: json["photos"] != null ? Photos.fromJson(json["photos"]) : null,
      thumbnailImg: json["thumbnail_img"] != null
          ? Photos.fromJson(json["thumbnail_img"])
          : null,
      videoProvider: json["video_provider"],
      videoLink: json["video_link"],
      tags: json["tags"],
      unitPrice: json["unit_price"],
      purchasePrice: json["purchase_price"],
      variantProduct: json["variant_product"],
      attributes: json["attributes"] != null
          ? List<String>.from(json["attributes"])
          : null,
      choiceOptions: json["choice_options"] != null
          ? List<ChoiceOption>.from(
              json["choice_options"].map((x) => ChoiceOption.fromJson(x)))
          : null,
      colors: json["colors"] != null ? List<String>.from(json["colors"]) : null,
      variations: json["variations"],
      stocks: json["stocks"] != null ? Stock.fromJson(json["stocks"]) : null,
      todaysDeal: json["todays_deal"],
      published: json["published"],
      approved: json["approved"],
      stockVisibilityState: json["stock_visibility_state"],
      cashOnDelivery: json["cash_on_delivery"],
      featured: json["featured"],
      sellerFeatured: json["seller_featured"] ?? 0,
      refundable: json["refundable"],
      currentStock: json["current_stock"],
      weight: json["weight"]?.toString(),
      minQty: json["min_qty"],
      lowStockQuantity: json["low_stock_quantity"],
      discount: json["discount"]?.toString(),
      discountType: json["discount_type"],
      discountStartDate: json["discount_start_date"],
      discountEndDate: json["discount_end_date"],
      tax: json["tax"] != null
          ? List<Tax>.from(json["tax"].map((x) => Tax.fromJson(x)))
          : null,
      taxType: json["tax_type"],
      shippingType: json["shipping_type"],
      shippingCost: json["shipping_cost"],
      isQuantityMultiplied: json["is_quantity_multiplied"],
      estShippingDays: json["est_shipping_days"],
      numOfSale: json["num_of_sale"],
      metaTitle: json["meta_title"],
      metaDescription: json["meta_description"],
      metaImg:
          json["meta_img"] != null ? Photos.fromJson(json["meta_img"]) : null,
      pdf: json["pdf"] != null ? Photos.fromJson(json["pdf"]) : null,
      slug: json["slug"],
      rating: json["rating"]?.toString(),
      barcode: json["barcode"],
      digital: json["digital"],
      auctionProduct: json["auction_product"],
      fileName: json["file_name"],
      filePath: json["file_path"],
      externalLink: json["external_link"],
      externalLinkBtn: json["external_link_btn"],
      wholesaleProduct: json["wholesale_product"],
      createdAt: json["created_at"] != null
          ? DateTime.parse(json["created_at"])
          : null,
      updatedAt: json["updated_at"] != null
          ? DateTime.parse(json["updated_at"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "lang": lang,
      "product_name": productName,
      "product_unit": productUnit,
      "description": description,
      "category_id": categoryId,
      "brand_id": brandId,
      "photos": photos?.toJson(),
      "thumbnail_img": thumbnailImg?.toJson(),
      "video_provider": videoProvider,
      "video_link": videoLink,
      "tags": tags,
      "unit_price": unitPrice,
      "purchase_price": purchasePrice,
      "variant_product": variantProduct,
      "attributes": attributes,
      "choice_options": choiceOptions?.map((x) => x.toJson()).toList(),
      "colors": colors,
      "variations": variations,
      "stocks": stocks?.toJson(),
      "todays_deal": todaysDeal,
      "published": published,
      "approved": approved,
      "stock_visibility_state": stockVisibilityState,
      "cash_on_delivery": cashOnDelivery,
      "featured": featured,
      "seller_featured": sellerFeatured,
      "refundable": refundable,
      "current_stock": currentStock,
      "weight": weight,
      "min_qty": minQty,
      "low_stock_quantity": lowStockQuantity,
      "discount": discount,
      "discount_type": discountType,
      "discount_start_date": discountStartDate,
      "discount_end_date": discountEndDate,
      "tax": tax?.map((x) => x.toJson()).toList(),
      "tax_type": taxType,
      "shipping_type": shippingType,
      "shipping_cost": shippingCost,
      "is_quantity_multiplied": isQuantityMultiplied,
      "est_shipping_days": estShippingDays,
      "num_of_sale": numOfSale,
      "meta_title": metaTitle,
      "meta_description": metaDescription,
      "meta_img": metaImg?.toJson(),
      "pdf": pdf?.toJson(),
      "slug": slug,
      "rating": rating,
      "barcode": barcode,
      "digital": digital,
      "auction_product": auctionProduct,
      "file_name": fileName,
      "file_path": filePath,
      "external_link": externalLink,
      "external_link_btn": externalLinkBtn,
      "wholesale_product": wholesaleProduct,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
    };
  }
}

class ChoiceOption {
  String? attributeId;
  List<String>? values;

  ChoiceOption({
    this.attributeId,
    this.values,
  });

  factory ChoiceOption.fromJson(Map<String, dynamic> json) => ChoiceOption(
        attributeId: json["attribute_id"],
        values: json["values"] != null
            ? List<String>.from(json["values"].map((x) => x))
            : null,
      );

  Map<String, dynamic> toJson() => {
        "attribute_id": attributeId,
        "values":
            values != null ? List<dynamic>.from(values!.map((x) => x)) : null,
      };
}

class StockValues {
  int? id;
  String? fileOriginalName;
  String? fileName;
  String? url;
  int? fileSize;
  String? extension;
  String? type;
  int? productId;
  String? variant;
  String? sku;
  dynamic price; // Change var to dynamic or a specific type if known
  int? qty;
  Photos? image;

  StockValues({
    this.id,
    this.fileOriginalName,
    this.fileName,
    this.url,
    this.fileSize,
    this.extension,
    this.type,
    this.productId,
    this.variant,
    this.sku,
    this.price,
    this.qty,
    this.image,
  });

  factory StockValues.fromJson(Map<String, dynamic> json) => StockValues(
        id: json["id"],
        fileOriginalName: json["file_original_name"],
        fileName: json["file_name"],
        url: json["url"],
        fileSize: json["file_size"],
        extension: json["extension"],
        type: json["type"],
        productId: json["product_id"],
        variant: json["variant"],
        sku: json["sku"],
        price: json["price"],
        qty: json["qty"],
        image: json["image"] != null ? Photos.fromJson(json["image"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "file_original_name": fileOriginalName,
        "file_name": fileName,
        "url": url,
        "file_size": fileSize,
        "extension": extension,
        "type": type,
        "product_id": productId,
        "variant": variant,
        "sku": sku,
        "price": price,
        "qty": qty,
        "image": image?.toJson(),
      };
}

class Photos {
  List<FileInfo>? data;

  Photos({
    this.data,
  });

  factory Photos.fromJson(Map<String, dynamic> json) => Photos(
        data: json["data"] != null
            ? List<FileInfo>.from(json["data"].map((x) => FileInfo.fromJson(x)))
            : null,
      );

  Map<String, dynamic> toJson() => {
        "data": data != null
            ? List<dynamic>.from(data!.map((x) => x.toJson()))
            : null,
      };
}

class Stock {
  List<StockValues>? data;

  Stock({
    this.data,
  });

  factory Stock.fromJson(Map<String, dynamic> json) => Stock(
        data: json["data"] != null
            ? List<StockValues>.from(
                json["data"].map((x) => StockValues.fromJson(x)))
            : null,
      );

  Map<String, dynamic> toJson() => {
        "data": data != null
            ? List<dynamic>.from(data!.map((x) => x.toJson()))
            : null,
      };
}

class Tax {
  int? id;
  int? productId;
  int? taxId;
  int? tax;
  String? taxType;
  DateTime? createdAt;
  DateTime? updatedAt;

  Tax({
    this.id,
    this.productId,
    this.taxId,
    this.tax,
    this.taxType,
    this.createdAt,
    this.updatedAt,
  });

  factory Tax.fromJson(Map<String, dynamic> json) => Tax(
        id: json["id"],
        productId: json["product_id"],
        taxId: json["tax_id"],
        tax: json["tax"],
        taxType: json["tax_type"],
        createdAt: json["created_at"] != null
            ? DateTime.parse(json["created_at"])
            : null,
        updatedAt: json["updated_at"] != null
            ? DateTime.parse(json["updated_at"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "tax_id": taxId,
        "tax": tax,
        "tax_type": taxType,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
