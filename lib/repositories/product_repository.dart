import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/data_model/category_response.dart';
import 'package:active_ecommerce_seller_app/data_model/product_delete_response.dart';
import 'package:active_ecommerce_seller_app/data_model/product_duplicate_response.dart';
import 'package:active_ecommerce_seller_app/data_model/product_review_response.dart';
import 'package:active_ecommerce_seller_app/data_model/products_response.dart';
import 'package:active_ecommerce_seller_app/data_model/remainig_product_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;
import '../data_model/common_response.dart';
import '../data_model/product/attribute_response_model.dart';
import '../data_model/product/brand_response_model.dart';
import '../data_model/product/color_response_model.dart';
import '../data_model/product/product_edit_response.dart';
import '../data_model/product/sub_category_model.dart';
import '../data_model/sub_category_master.dart';
import '../data_model/verify_coupon_master.dart';

class ProductRepository {
  Future<ProductsResponse> getProducts({name = "", page = 1}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/all"
        "?page=${page}&name=${name}");

    print(url.toString());
    print("Token ${access_token.$}");

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    });
    print("product res  " + response.body.toString());
    return productsResponseFromJson(response.body);
  }

  productDuplicateReq({required id}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/product/duplicate/$id");

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    });
    print("product res  " + response.body.toString());
    return productDuplicateResponseFromJson(response.body);
  }

  productDeleteReq({required id}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/product/delete/$id");

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    });
    print("product res  " + response.body.toString());
    return deleteProductFromJson(response.body);
  }

  productStatusChangeReq({required id, status}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/product/change-status");

    var post_body = jsonEncode({"id": id, "status": status});
    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.post(url, headers: reqHeader, body: post_body);

    print("product res  " + response.body.toString());
    return deleteProductFromJson(response.body);
  }

  productFeaturedChangeReq({required id, required featured}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/product/change-featured");

    var post_body = jsonEncode({"id": id, "featured_status": featured});
    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.post(url, headers: reqHeader, body: post_body);

    print("product res  " + response.body.toString());
    return deleteProductFromJson(response.body);
  }

  remainingUploadProducts() async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/products/remaining-uploads");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("product res  " + response.body.toString());
    return remainingProductFromJson(response.body);
  }

  Future<ProductReviewResponse> getProductReviewsReq() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/reviews");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("product res  " + response.body.toString());
    return productReviewResponseFromJson(response.body);
  }

  Future<ProductEditResponse> productEdit({required id, lang = "en"}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/products/selleredit/$id?lang=$lang");

    print("Product edit " + url.toString());

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    });
    //print("product res  "+response.body.toString());
    return productEditResponseFromJson(response.body);
  }

  Future<CommonResponse> addProductResponse(postBody) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/selleradd");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json",
      "Accept": "application/json"
    };
    print("Add Product Url " + url.toString());
    print("Hedares " + jsonEncode(reqHeader));
    log("Add Product Params " + postBody);

    final response = await http.post(url, headers: reqHeader, body: postBody);
    print("addProductResponse  " + response.body.toString());

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> updateProductResponse(
      postBody, productId, lang) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/products/sellerupdate/$productId?lang=$lang");
    print("Update Product" + url.toString());

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json",
      "Accept": "application/json"
    };
    print("Update Product" + jsonEncode(reqHeader));
    log("Params " + postBody);

    //print(productId);
    //print(postBody);
    //print(access_token.$);

    final response = await http.post(url, headers: reqHeader, body: postBody);

    //print("product res  "+response.body.toString());

    return commonResponseFromJson(response.body);
  }

  Future<CategoryResponse> getCategoryRes() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/sellercategory");

    print("Url  ${url.toString()}");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("getCategoryRes  " + response.body.toString());

    return categoryResponseFromJson(response.body);
  }

  Future<BrandResponse> getBrandRes() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/sellerbrands");
    print("Url  ${url.toString()}");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("getBrandRes  " + response.body.toString());

    return brandResponseFromJson(response.body);
  }

  Future<BrandResponse> getTaxRes() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/sellertaxes");
    print("Url  ${url.toString()}");
    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    final response = await http.get(url, headers: reqHeader);
    return brandResponseFromJson(response.body);
  }

  Future<AttributeResponse> getAttributeRes() async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/products/sellerattributes");
    print("Url  ${url.toString()}");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("getAttributeRes  " + response.body.toString());

    return attributeResponseFromJson(response.body);
  }

  Future<ColorResponse> getColorsRes() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/products/sellercolors");
    print("Url  ${url.toString()}");

    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: reqHeader);
    print("getColorsRes  " + response.body.toString());

    return colorResponseFromJson(response.body);
  }

  Future<SubCategoryMaster> getSubCategoryResponse() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/sub-categoriesList");
    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    final response = await http.get(url, headers: reqHeader);
    print("Subcategory Response ${response.request?.url.toString()}");
    print("Subcategory Response ${response.body}");
    print("Subcategory Response ${response.request?.headers}");
    return SubCategoryMaster.fromJson(jsonDecode(response.body));
  }

  Future<VerifyCouponMaster> verufyCouponCode(
      {String? couponCode, String? totalAmount}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/seller/verifyCouponCode");
    var reqHeader = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    final response = await http.post(url,
        headers: reqHeader,
        body: jsonEncode({"coupon_code": couponCode, "total_amount": totalAmount}));
    print("Coupon Response ${response.body}");
    return VerifyCouponMaster.fromJson(jsonDecode(response.body));
  }


  Future<SubCategoryModel> getSubCategoryNew() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/sub-categoriesList");

    final response = await http.get(url);
    print("Subcategory Response ${response.request?.url.toString()}");
    print("Subcategory Response ${response.body}");
    return SubCategoryModel.fromJson(jsonDecode(response.body));
  }

}
