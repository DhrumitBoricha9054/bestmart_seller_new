import 'package:active_ecommerce_seller_app/custom/input_decorations.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/route_transaction.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/shop_location.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';
import 'package:active_ecommerce_seller_app/data_model/shop_info_response.dart';
import 'package:flutter/material.dart';

class ShopAddress extends StatefulWidget {
  const ShopAddress({super.key});

  @override
  State<ShopAddress> createState() => _ShopAddressState();
}

class _ShopAddressState extends State<ShopAddress> {
  String? shopAddress;
  String? shopName;
  ShopInfo? shopInfo;
  bool isLoading = true;
  bool hasError = false;
  ShopRepository shopRepository = ShopRepository();

  @override
  void initState() {
    super.initState();
    _loadShopInfo();
  }

  Future<void> _loadShopInfo() async {
    try {
      setState(() {
        isLoading = true;
        hasError = false;
      });
      ShopInfoResponse response = await shopRepository.getShopInfo();
      if (response.success == true && response.shopInfo != null) {
        setState(() {
          shopInfo = response.shopInfo;
          shopName = shopInfo?.name ?? '';
          shopAddress = shopInfo?.address ?? '';
          isLoading = false;
        });
      } else {
        setState(() {
          hasError = true;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
      debugPrint('Error loading shop info: $e');
    }
  }

  Map<String, String> parseAddress(String address) {
    try {
      final parts = address.split(",");
      final shopNo = parts[0].trim(); // "125A/CC"
      final addressLine =
      parts.length > 2 ? "${parts[1].trim()}, ${parts[2].trim()}" : "";

      // Gujarat-380049 ne split
      final statePincode = parts.length > 3 ? parts[3].trim().split("-") : [];
      final state = statePincode.isNotEmpty ? statePincode[0].trim() : "";
      final pincode = statePincode.length > 1 ? statePincode[1].trim() : "";

      final country = parts.length > 4 ? parts[4].trim() : "";

      return {
        "Shop No": shopNo,
        "Address": addressLine,
        "State": state,
        "Pincode": pincode,
        "Country": country,
      };
    } catch (e) {
      debugPrint("Address parsing error: $e");
      return {};
    }
  }

  @override
  Widget build(BuildContext context) {
    final parsedAddress = (shopAddress != null && shopAddress!.isNotEmpty)
        ? parseAddress(shopAddress!)
        : {};

    return Scaffold(
      appBar: MyAppBar(context: context, title: "Shop Address").show(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : hasError
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              "Failed to load shop information",
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadShopInfo,
              child: const Text("Retry"),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                  border: Border.all(
                      color: MyTheme.app_accent_color, width: 1),
                  borderRadius: BorderRadius.circular(8)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: MyTheme.app_accent_color
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.store_mall_directory,
                          color: MyTheme.app_accent_color,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        shopName ?? "",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      if (shopAddress != null &&
                          shopAddress!.isNotEmpty)
                        Icon(
                          Icons.check_circle_rounded,
                          size: 16,
                          color: Colors.green,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: MyTheme.grey_153.withAlpha(20),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/icon/shop_address.png",
                              height: 26,
                              width: 26,
                              color: MyTheme.app_accent_color,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "Shop Address",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.blue[700],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        for (var entry in parsedAddress.entries)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4.0),
                            child: Row(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${entry.key} : ",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    entry.value,
                                    style: const TextStyle(
                                        color: Colors.black87),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor:
                  MyTheme.app_accent_color.withAlpha(50),
                  minimumSize: Size(
                      MediaQuery.of(context).size.width - 16, 90.0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      side: const BorderSide(
                          color: MyTheme.app_accent_color,
                          width: 1.0))),
              child: const Column(
                children: [
                  Text(
                    "Update your address",
                    style: TextStyle(
                        fontSize: 13,
                        color: MyTheme.app_accent_color,
                        fontWeight: FontWeight.bold),
                  ),
                  Icon(
                    Icons.add_sharp,
                    color: MyTheme.app_accent_color,
                    size: 30,
                  ),
                ],
              ),
              onPressed: () {
                String? shopNo;
                if (shopAddress != null &&
                    shopAddress!.isNotEmpty) {
                  final firstPart =
                  shopAddress!.split(",").first.trim();
                  shopNo = firstPart;
                }
                MyTransaction(context: context).push(
                  ShopLocation(
                    shopName: shopName,
                    shopNo: shopNo,
                    shopAddress: shopAddress,
                    latitude: shopInfo?.lattitude,
                    longitude: shopInfo?.longitude,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget getTextField({
    required TextEditingController controller,
    required TextInputAction textInputAction,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 5),
          child: Text(
            hint,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          height: 36,
          child: TextField(
            controller: controller,
            textInputAction: textInputAction,
            autofocus: false,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: hint, fillColor: Colors.grey.shade50),
          ),
        ),
        const SizedBox(height: 20.0),
      ],
    );
  }
}
