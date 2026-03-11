import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/data_model/common_response.dart';
import 'package:active_ecommerce_seller_app/data_model/offer_create_response.dart';
import 'package:active_ecommerce_seller_app/data_model/offer_list_response.dart';
import 'package:active_ecommerce_seller_app/data_model/edit_offer_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class OfferRepository {
  Future<OfferListResponse> getOffers() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/offer/all");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
    };
    final response = await http.get(url, headers: header);
    print("get offers res " + response.body);
    return offerListResponseFromJson(response.body);
  }

  Future<OfferCreateResponse> createOffer(var post_body) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/offer/create");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
    print("create offer body " + post_body);

    final response = await http.post(url, headers: header, body: post_body);

    print("create offer res " + response.body);

    return offerCreateResponseFromJson(response.body);
  }

  Future<EditOfferResponse> editOffer(String id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/offer/edit/$id");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: header);

    print("edit offer " + response.body.toString());

    return editOfferResponseFromJson(response.body);
  }

  Future<OfferCreateResponse> updateOffer(var post_body, String id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/offer/update/$id");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json",
      "Accept": "application/json"
    };
    print("update offer body " + post_body);
    print("update offer url " + url.toString());

    final response = await http.post(url, headers: header, body: post_body);

    print("update offer res " + response.body);

    return offerCreateResponseFromJson(response.body);
  }

  Future<CommonResponse> deleteOffer(String id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/offer/delete/$id");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };

    final response = await http.get(url, headers: header);

    return commonResponseFromJson(response.body);
  }
}

