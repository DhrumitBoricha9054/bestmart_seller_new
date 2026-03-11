import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/data_model/category_wise_product_response.dart';
import 'package:active_ecommerce_seller_app/data_model/chart_response.dart';
import 'package:active_ecommerce_seller_app/data_model/common_response.dart';
import 'package:active_ecommerce_seller_app/data_model/message_master.dart';
import 'package:active_ecommerce_seller_app/data_model/seller_package_response.dart';
import 'package:active_ecommerce_seller_app/data_model/shop_package_response.dart';
import 'package:active_ecommerce_seller_app/data_model/top_12_product_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../data_model/shop_info_response.dart';
import '../data_model/shop_time_master.dart';

class ShopRepository {

  Future<Top12ProductResponse> getTop12ProductRequest() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/dashboard/top-12-product");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);
    return top12ProductResponseFromJson(response.body);
  }

  Future<List<ChartResponse>> chartRequest() async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/dashboard/sales-stat");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);

    log("chartRequest res" + response.body.toString());
    return chartResponseFromJson(response.body);
  }

  Future<SellerPackageResponse> getSellerPackageRequest() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/seller-packages-list/${seller_id.$}");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };

    print("Package URL: " + url.toString());

    try {
      final response = await http.get(url, headers: header);
      print("Package response body: " + response.body.toString());

      if (response.statusCode == 200) {
        return sellerPackageResponseFromJson(response.body);
      } else {
        // Handle non-200 status codes if needed
        throw Exception('Failed to load seller packages: ${response.statusCode}');
      }
    } catch (e) {
      // Handle any exceptions thrown during the HTTP request
      print("Error fetching seller packages: $e");
      throw Exception('Failed to fetch seller packages: $e');
    }
  }

  Future<CommonResponse> purchaseFreePackageRequest(packageId) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/seller-package/free-package");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json",
    };

    var post_data = jsonEncode({
      "package_id": packageId,
      "payment_option": "No Method",
      "amount": 0,
      "seller_id": seller_id.$  // Make sure to include seller_id if required by your API
    });

    log("Free Package Request URL: " + url.toString());
    log("Request Body: " + post_data.toString());

    try {
      final response = await http.post(url, headers: header, body: post_data);

      log("Free Package Response: " + response.body.toString());
      log("Status Code: " + response.statusCode.toString());

      if (response.statusCode == 200) {
        return commonResponseFromJson(response.body);
      } else {
        throw Exception('Failed to purchase free package. Status code: ${response.statusCode}');
      }
    } catch (e) {
      log("Error in purchaseFreePackageRequest: $e");
      throw Exception('Failed to purchase free package: $e');
    }
  }

  // Future<CommonResponse> purchaseFreePackageRequest(packageId) async {
  //   Uri url =
  //       Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/seller-package/free-package");
  //
  //   Map<String, String> header = {
  //     "App-Language": app_language.$,
  //     "Authorization": "Bearer ${access_token.$}",
  //     "Content-Type": "application/json",
  //   };
  //
  //   var post_data = jsonEncode(
  //       {"package_id": packageId, "payment_option": "No Method", "amount": 0});
  //
  //   log("package url " + url.toString());
  //
  //   final response = await http.post(url, headers: header, body: post_data);
  //
  //   log("package res body " + response.body.toString());
  //
  //   return commonResponseFromJson(response.body);
  //
  //
  // }

  Future<List<CategoryWiseProductResponse>>
      getCategoryWiseProductRequest() async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/dashboard/category-wise-products");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);
    return categoryWiseProductResponseFromJson(response.body);
  }

  Future<ShopInfoResponse> getShopInfo() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/shop/info");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };

    try {
      final response = await http.get(url, headers: header);
      print("URL (getShopInfo): ${url.toString()}");
      print("Token: ${access_token.$}");
      print("Shop Info Response: ${response.body.toString()}");

      if (response.statusCode == 200) {
        return shopInfoResponseFromJson(response.body); // Assuming this function is correctly generated
      } else {
        throw Exception('Failed to load shop info: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching shop info: $e");
      throw Exception('Failed to fetch shop info: $e');
    }
  }

  Future<ShopPackageResponse> getShopPackage() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/package/info");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);
    log("shop info " + response.body.toString());
    return shopPackageResponseFromJson(response.body);
  }

  Future<CommonResponse> updateShopSetting(var post_body) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/shop-update");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    log("updateShopSetting body" + post_body.toString());

    final response = await http.post(url, headers: header, body: post_body);

    log("shop info " + response.body.toString());
    return commonResponseFromJson(response.body);
  }

  Future<MessageMaster> checkOfflineApproval(String post_body) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/validatesellerpackage");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    log("Url ${AppConfig.BASE_URL_WITH_PREFIX}/validatesellerpackage");
    log("updateShopSetting body" + post_body.toString());

    final response = await http.post(url, headers: header, body: post_body);
    return MessageMaster.fromJson(jsonDecode(response.body));
  }

  Future<CommonResponse> storeShopTime(String post_body) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/storeShopTime");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    log("Url ${AppConfig.BASE_URL_WITH_PREFIX}/storeShopTime");
    log("updateShopSetting body" + post_body.toString());

    final response = await http.post(url, headers: header, body: post_body);
    return CommonResponse.fromJson(jsonDecode(response.body));
  }

  Future<ShopTimeMaster> getShopTime() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/showShopTime");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);
    log("auth token " + access_token.$);
    log("url " + url.toString());
    log("response " + response.body.toString());

    return ShopTimeMaster.fromJson(jsonDecode(response.body));
  }

  Future<CommonResponse> updateShopTime(String post_body) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL_WITH_PREFIX}/updateShopTime");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    log("Url ${AppConfig.BASE_URL_WITH_PREFIX}/storeShopTime");
    log("updateShopSetting body" + post_body.toString());

    final response = await http.post(url, headers: header, body: post_body);
    return CommonResponse.fromJson(jsonDecode(response.body));
  }
}
