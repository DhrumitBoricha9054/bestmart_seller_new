import 'dart:developer';

import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/data_model/address_update_model.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_address_update_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';

import 'main.dart';

class ShopAddressUpdate extends StatefulWidget {
  final String businessName;
  final String shopNo;
  final String address;
  final String lat;
  final String long;

  const ShopAddressUpdate({
    super.key,
    required this.businessName,
    required this.shopNo,
    required this.address,
    required this.lat,
    required this.long,
  });

  @override
  State<ShopAddressUpdate> createState() => _ShopAddressUpdateState();
}

class _ShopAddressUpdateState extends State<ShopAddressUpdate> {
  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController shopNoController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  BuildContext? loadingContext;
  @override
  void initState() {
    super.initState();
    shopNameController.text = widget.businessName;
    shopNoController.text = widget.shopNo;
    if (widget.address.isNotEmpty) {
      final parts = widget.address.split(",");
      if (parts.isNotEmpty) {
        addressController.text =
            (parts[0] + (parts.length > 1 ? ", ${parts[1]}" : "")).trim();
      }
      if (parts.length > 2) stateController.text = parts[2].trim();
      if (parts.length > 3) pinCodeController.text = parts[3].trim();
      if (parts.length > 4) countryController.text = parts[4].trim();
    }
  }

  @override
  void dispose() {
    shopNameController.dispose();
    addressController.dispose();
    shopNoController.dispose();
    pinCodeController.dispose();
    stateController.dispose();
    countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(
      color: MyTheme.app_accent_color,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(context: context, title: "Update Shop Address").show(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Shop info',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Container(
              width: double.infinity,
              height: 1,
              color: MyTheme.dark_grey,
              margin: const EdgeInsets.symmetric(vertical: 15),
            ),
            _buildInputField("Shop Name", shopNameController,
                readOnly: true, titleStyle: titleStyle),
            _buildInputField("Shop no", shopNoController,
                hint: "Enter shop no.", titleStyle: titleStyle),
            _buildInputField("Address", addressController,
                readOnly: true, titleStyle: titleStyle),
            _buildInputField("State", stateController,
                readOnly: true, titleStyle: titleStyle),
            _buildInputField("Pincode", pinCodeController,
                readOnly: true, titleStyle: titleStyle),
            _buildInputField("Country", countryController,
                readOnly: true, titleStyle: titleStyle),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 5, 16, 30),
        child: SizedBox(
          height: 45,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyTheme.app_accent_color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.0),
              ),
            ),
            onPressed: () {
              if (isValid()) {
                shopAddressUpdate();
              }
            },
            child: const Text(
              "Confirm",
              style: TextStyle(
                fontSize: 13,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void shopAddressUpdate() async {
    final updatedAddress =
        "${shopNoController.text.trim()}, ${addressController.text.trim()}, ${stateController.text.trim()}-${pinCodeController.text.trim()}, ${countryController.text.trim()}";
    loading();

    try {
      AddressUpdateMaster response =
          await AddressUpdateRepository().updateShopAddress(
        address: updatedAddress,
        latitude: widget.lat,
        longitude: widget.long,
      );

      hideProgressDialog();

      if (response.success == true) {
        ToastComponent.showDialog(
          response.message ?? "Address updated successfully",
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong,
        );

        Navigator.pushAndRemoveUntil(
          context,
          CupertinoPageRoute(builder: (context) => Main()),
          (route) => false,
        );
      } else {
        ToastComponent.showDialog(
          response.message ?? "Failed to update address",
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong,
        );
      }
    } catch (e) {
      hideProgressDialog();
      ToastComponent.showDialog(
        "Oops! Something went wrong",
        context: context,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      log("Address update error: $e");
    }
  }

  bool isValid() {
    if (shopNoController.text.isEmpty) {
      ToastComponent.showDialog(
        "Please enter shop no.",
        context: context,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return false;
    } else {
      return true;
    }
  }

  void loading() {
    showDialog(
      context: context,
      builder: (context) {
        loadingContext = context;
        return const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 10),
              Text("Please wait..."),
            ],
          ),
        );
      },
    );
  }

  void hideProgressDialog() {
    if (loadingContext != null) {
      Navigator.pop(loadingContext!);
      loadingContext = null;
    }
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller, {
    String? hint,
    bool readOnly = false,
    required TextStyle titleStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: titleStyle),
          const SizedBox(height: 5),
          Container(
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.white,
              border: Border.all(color: MyTheme.app_accent_color, width: 0.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 20,
                  offset: const Offset(0.0, 10.0),
                )
              ],
            ),
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              style: TextStyle(
                fontSize: 13.0,
                color: MyTheme.dark_grey,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 13.0,
                  color: MyTheme.textfield_grey,
                ),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
