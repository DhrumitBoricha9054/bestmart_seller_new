import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/data_model/common_response.dart';
import 'package:active_ecommerce_seller_app/data_model/offer_create_response.dart';
import 'package:active_ecommerce_seller_app/data_model/offer_list_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class OfferRepository {
  Future<OfferListResponse> getOffers() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/videos");

    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Accept": "application/json",
    };
    final response = await http.get(url, headers: header);
    print("get videos res " + response.body);
    return offerListResponseFromJson(response.body);
  }

  Future<OfferCreateResponse> createOffer({
    required String title,
    String? videoUrl,
    String? description,
  }) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/videos/store");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Accept": "application/json",
    });

    request.fields['title'] = title;
    if (videoUrl != null && videoUrl.isNotEmpty) {
      request.fields['video_url'] = videoUrl;
    }
    if (description != null && description.isNotEmpty) {
      request.fields['description'] = description;
    }

    print("create video fields: ${request.fields}");

    var streamedResponse = await request.send();
    var responseBody = await streamedResponse.stream.bytesToString();

    print("create video res: $responseBody");

    return offerCreateResponseFromJson(responseBody);
  }

  Future<OfferCreateResponse> updateOffer({
    required String videoId,
    String? title,
    String? videoUrl,
    String? description,
  }) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/videos/update");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Accept": "application/json",
    });

    request.fields['video_id'] = videoId;
    if (title != null && title.isNotEmpty) {
      request.fields['title'] = title;
    }
    if (videoUrl != null && videoUrl.isNotEmpty) {
      request.fields['video_url'] = videoUrl;
    }
    if (description != null && description.isNotEmpty) {
      request.fields['description'] = description;
    }

    print("update video fields: ${request.fields}");

    var streamedResponse = await request.send();
    var responseBody = await streamedResponse.stream.bytesToString();

    print("update video res: $responseBody");

    return offerCreateResponseFromJson(responseBody);
  }

  Future<CommonResponse> deleteOffer(String id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL_WITH_PREFIX}/videos/delete");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Accept": "application/json",
    });

    request.fields['video_id'] = id;

    var streamedResponse = await request.send();
    var responseBody = await streamedResponse.stream.bytesToString();

    return commonResponseFromJson(responseBody);
  }
}
