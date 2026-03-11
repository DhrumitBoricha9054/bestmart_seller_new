import 'dart:developer';
import 'package:active_ecommerce_seller_app/app_config.dart';
import 'package:active_ecommerce_seller_app/data_model/address_update_model.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AddressUpdateRepository {
  Future<AddressUpdateMaster> updateShopAddress({
    required String address,
    required String latitude,
    required String longitude,
  }) async {
    var postBody = jsonEncode({
      "user_id": seller_id.$.toString(),
      "address": address,
      "latitude": latitude,
      "longitude": longitude,
    });

    Uri url = Uri.parse("${AppConfig.BASE_URL}/shops_address_update");

    log("Address Update URL: $url");
    log("Request Body: $postBody");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "App-Language": app_language.$,
      },
      body: postBody,
    );

    log('Response: ${response.body}');

    if (response.statusCode == 200) {
      return addressUpdateMasterFromJson(response.body);
    } else {
      throw Exception(
          "Failed to update address: ${response.statusCode} ${response.body}");
    }
  }
}
