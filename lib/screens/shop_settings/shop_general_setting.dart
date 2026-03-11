import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/device_info.dart';
import 'package:active_ecommerce_seller_app/custom/input_decorations.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/submitButton.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/data_model/product/sub_category_model.dart';
import 'package:active_ecommerce_seller_app/data_model/shop_info_response.dart';
import 'package:active_ecommerce_seller_app/helpers/file_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/file_upload_repository.dart';
import 'package:active_ecommerce_seller_app/repositories/product_repository.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toast/toast.dart';

import '../../helpers/common_utils.dart';
import '../../ui_elements/chips_input.dart';

class ShopGeneralSetting extends StatefulWidget {
  const ShopGeneralSetting({Key? key}) : super(key: key);

  @override
  State<ShopGeneralSetting> createState() => _ShopGeneralSettingState();
}

class _ShopGeneralSettingState extends State<ShopGeneralSetting> {
  BuildContext? loadingContext;

  String avatar_original = "";
  String _imageId = "";
  List<String> _errors = [];

  bool _faceData = false;

  //for image uploading
  final ImagePicker _picker = ImagePicker();
  XFile? _file;

  TextEditingController nameEditingController = TextEditingController(text: "");
  TextEditingController addressEditingController =
      TextEditingController(text: "");

  TextEditingController offerController = TextEditingController(text: "");
  TextEditingController titleEditingController =
      TextEditingController(text: "");
  TextEditingController phoneEditingController =
      TextEditingController(text: "");
  TextEditingController descriptionEditingController =
      TextEditingController(text: "");

  int productUploadLimit = 0;

  List<SubCategoryD> subCategoryList = [];
  List<SubCategoryD> selectedSubcategory = [];

  Future<bool> _getAccountInfo() async {
    ShopInfoResponse response = await ShopRepository().getShopInfo();
    Navigator.pop(loadingContext!);
    avatar_original = response.shopInfo?.logo ?? '';
    nameEditingController.text = response.shopInfo?.name ?? '';
    addressEditingController.text = response.shopInfo?.address ?? '';
    titleEditingController.text = response.shopInfo?.title ?? ' ';
    descriptionEditingController.text = response.shopInfo?.description ?? '';
    phoneEditingController.text = response.shopInfo?.phone ?? '';
    _imageId = response.shopInfo?.uploadId ?? '';
    productUploadLimit = response.shopInfo?.productUploadLimit ?? '';

    if (response.shopInfo?.todayOffer != null &&
        response.shopInfo!.todayOffer!.isNotEmpty) {
      offerController.text = response.shopInfo?.todayOffer ?? '';
    }
    getSubCategory(response);

    _faceData = true;
    setState(() {});
    return true;
  }

  updateInfo() async {
    Map<String, dynamic> mapParams = {
      "name": nameEditingController.text.trim(),
      "address": addressEditingController.text.trim(),
      "phone": phoneEditingController.text.trim(),
      "meta_title": titleEditingController.text.trim(),
      "meta_description": descriptionEditingController.text.trim(),
      "logo": _imageId
    };

    if (selectedSubcategory != null && selectedSubcategory.length > 0) {
      mapParams["sub_cat_ids"] =
          selectedSubcategory.map((e) => e.id.toString()).toList().join(",");
    }

    if (offerController.text.isNotEmpty) {
      mapParams["today_offer"] = offerController.text;
    }

    var postBody = jsonEncode(mapParams);

    print("SHOP SETTINGS $postBody");
    loadingShow();
    var response = await ShopRepository().updateShopSetting(postBody);
    Navigator.pop(loadingContext!);

    if (response.result ?? false) {
      ToastComponent.showDialog(response.message ?? '',
          context: context,
          backgroundColor: MyTheme.white,
          duration: Toast.lengthLong,
          gravity: Toast.center);
    } else {
      ToastComponent.showDialog(response.message ?? '',
          context: context,
          backgroundColor: MyTheme.white,
          duration: Toast.lengthLong,
          gravity: Toast.center);
    }
  }

  getSubCategory(ShopInfoResponse shopInfoResponse) async {
    print('getSubCategory to plz come ..........');
    SubCategoryModel subCategoryMaster =
        await ProductRepository().getSubCategoryNew();
    print('subCategoryMaster :- $subCategoryMaster');
    subCategoryList.addAll(subCategoryMaster.data ?? []);
    print('subCategoryList :- $subCategoryList');
    if (shopInfoResponse.shopInfo?.subcategoryIds != null &&
        shopInfoResponse.shopInfo!.subcategoryIds!.isNotEmpty) {
      print('getSubCategory to if come........');
      List<String> subCatids =
          shopInfoResponse.shopInfo?.subcategoryIds?.split(",") ?? [];
      print('subCatids :- ${subCatids}');
      subCategoryList.forEach((element) {
        // print('subCategoryList forEach :- $element');
        if (subCatids.contains(element.id.toString())) {
          print('subCatids.contains if call.............');
          selectedSubcategory.add(element);
        }
      });
    }
    setState(() {});
  }

  faceData() {
    WidgetsBinding.instance.addPostFrameCallback((_) => loadingShow());
    _getAccountInfo();
  }

  chooseAndUploadImage(context) async {
    _file = await _picker.pickImage(source: ImageSource.gallery);
    String base64Image = FileHelper.getBase64FormateFile(_file?.path ?? '');
    String fileName = _file?.path.split("/").last ?? '';

    var imageUploadResponse = await FileUploadRepository().imageUpload(
      image: base64Image,
      filename: fileName,
    );

    if (imageUploadResponse.result == false) {
      ToastComponent.showDialog(imageUploadResponse.message ?? '',
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
      return;
    } else {
      ToastComponent.showDialog(imageUploadResponse.message ?? '',
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
      avatar_original = imageUploadResponse.path ?? '';
      _imageId = imageUploadResponse.upload_id.toString();
      setState(() {});
    }
    // }
  }

  formValidation() {
    _errors = [];
    if (nameEditingController.text.trim().isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_name_error);
    }
    if (phoneEditingController.text.trim().isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_phone_error);
    }
    if (addressEditingController.text.trim().isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_address_error);
    }
    if (titleEditingController.text.trim().isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_title_error);
    }
    if (descriptionEditingController.text.trim().isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_description_error);
    }
    if (_imageId != null && _imageId.isEmpty) {
      _errors.add(LangText(context: context)
          .getLocal()
          .general_setting_screen_logo_error);
    }

    setState(() {});
  }

  // Future<void> onRefresh() {
  //   faceData();
  //   return Future.delayed(Duration(seconds: 2));
  // }

  // Implementing onRefresh function
  Future<void> onRefresh() async {
    await faceData(); // Assuming faceData is an asynchronous function to fetch data
    setState(() {
      // Clear subCategoryList
      subCategoryList.clear();
      // Optionally, reset selectedSubcategory or any other state variables
      selectedSubcategory.clear();
    });
    return Future.delayed(Duration(seconds: 2));
  }

  // Function to clear subCategoryList
  void clearSubCategoryList() {
    setState(() {
      subCategoryList.clear();
    });
  }

  @override
  void initState() {
    faceData();

    // TODO: implement initState
    super.initState();
  }

  List<SubCategoryD> parseSelectedSubcategory(String data) {
    final List<dynamic> jsonData = jsonDecode(data);
    return jsonData.map((item) => SubCategoryD.fromJson(item)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
              context: context,
              title: LangText(context: context)
                  .getLocal()
                  .shop_setting_screen_general_setting)
          .show(),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                ),
                buildShopName(),
                SizedBox(
                  height: 14,
                ),
                buildShopLogo(),
                SizedBox(
                  height: 14,
                ),
                buildShopPhone(),
                SizedBox(
                  height: 14,
                ),
                buildShopAddress(),
                SizedBox(
                  height: 14,
                ),
                buildShopTitle(),
                SizedBox(
                  height: 14,
                ),
                if (subCategoryList.length > 0) ...[
                  InkWell(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                    },
                    child: Text(
                      "Keywords",
                      style: TextStyle(
                          fontSize: 12,
                          color: MyTheme.font_grey,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 14,
                  ),
                  Container(
                    padding: EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5.0),
                      boxShadow: [
                        BoxShadow(
                          color: MyTheme.light_grey,
                          blurRadius: 5.0,
                          spreadRadius: 5.0,
                          offset: Offset.zero,
                        )
                      ],
                    ),
                    child: ChipsInput<SubCategoryD>(
                      initialValue: selectedSubcategory,
                      maxChips: productUploadLimit,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                      ),
                      findSuggestions: (String query) async {
                        if (query.isNotEmpty) {
                          var lowercaseQuery = query.toLowerCase();
                          final results = subCategoryList.where((profile) {
                            return profile.name
                                ?.toLowerCase()
                                .contains(lowercaseQuery) ??
                                false;
                          }).toList(growable: false)
                            ..sort((a, b) => (a.name
                                ?.toLowerCase()
                                .indexOf(lowercaseQuery) ??
                                0)
                                .compareTo(b.name
                                ?.toLowerCase()
                                .indexOf(lowercaseQuery) ??
                                0));
                          return results;
                        }
                        return subCategoryList;
                      },
                      // onChanged: (List<SubCategoryD> data) {
                      //   if (data != null && data.isNotEmpty) {
                      //     selectedSubcategory = data;
                      //     setState(() {});
                      //
                      //     if (selectedSubcategory.length == productUploadLimit) {
                      //       CommonUtils.showRedToast(
                      //           "Please upgrade your package to select more categories", context);
                      //     }
                      //   }
                      // },
                      chipBuilder: (context, state, SubCategoryD profile) {
                        print('uniqueKey :- ${ValueKey(profile.id)}');
                        return InputChip(
                          backgroundColor: MyTheme.app_accent_color,
                          key: ObjectKey(profile),
                          label: Text(
                            profile.name ?? '',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.0,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          onDeleted: () {
                            setState(() {
                              //state.deleteChip(profile);
                              selectedSubcategory.remove(profile);
                            });
                          },
                          deleteIcon:
                          Icon(Icons.close, size: 18, color: Colors.white),
                          deleteIconColor: Colors.white,
                          materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                            // Adjust the radius as needed
                            side: BorderSide(
                              color: Colors.transparent, // No border
                            ),
                          ),
                        );
                      },
                      suggestionBuilder: (context, List<SubCategoryD> suggestions) {
                        return SizedBox(
                          height: 10,
                          child: ListView.builder(
                            itemCount: suggestions.length,
                            itemBuilder: (context, index) {
                              final profile = suggestions[index];
                              return ListTile(
                                title: Text(
                                  profile.name ?? '',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                onTap: () {
                                  //state.selectSuggestion(profile);
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    height: 14,
                  ),
                ] else ...[
                  Text(
                    "Sub Category",
                    style: TextStyle(
                        fontSize: 12,
                        color: MyTheme.font_grey,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 14,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5.0),
                        boxShadow: [
                          BoxShadow(
                            color: MyTheme.light_grey,
                            blurRadius: 5.0,
                            spreadRadius: 5.0,
                            offset: Offset.zero,
                          )
                        ]),
                    child: Text("Loading..."),
                  ),
                  SizedBox(
                    height: 14,
                  ),
                ],
                buildShopOffer(),
                SizedBox(
                  height: 14,
                ),
                buildShopDes(),
                SizedBox(
                  height: 14,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                      _errors.length,
                      (index) => Text(
                            _errors[index],
                            style: TextStyle(fontSize: 15, color: MyTheme.red),
                          )),
                ),
                SizedBox(
                  height: 20,
                ),
                SubmitBtn.show(
                    radius: 6,
                    elevation: 5,
                    alignment: Alignment.center,
                    width: DeviceInfo(context).getWidth(),
                    backgroundColor: MyTheme.app_accent_color,
                    height: 48,
                    padding: EdgeInsets.zero,
                    onTap: () {
                      formValidation();
                      if (_errors.isEmpty) {
                        updateInfo();
                      }
                    },
                    child: Text(
                      LangText(context: context).getLocal().common_save,
                      style: TextStyle(fontSize: 17, color: MyTheme.white),
                    )),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Column buildShopDes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_description,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          width: DeviceInfo(context).getWidth(),
          backgroundColor: MyTheme.white,
          height: 80,
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          borderColor: MyTheme.noColor,
          borderRadius: 6,
          child: TextField(
            controller: descriptionEditingController,
            decoration: InputDecoration.collapsed(
                hintText:
                    "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable",
                hintStyle: TextStyle(color: MyTheme.grey_153, fontSize: 12)),
            maxLines: 6,
          ),
        ),
      ],
    );
  }

  Column buildShopTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_title,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          height: 40,
          width: DeviceInfo(context).getWidth(),
          backgroundColor: MyTheme.white,
          borderRadius: 10,
          child: TextField(
            controller: titleEditingController,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: "Filon Asset Store",
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  Column buildShopPhone() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_phone,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          elevation: 5,
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          borderWidth: 0,
          backgroundColor: MyTheme.white,
          height: 40,
          width: DeviceInfo(context).getWidth(),
          borderColor: MyTheme.light_grey,
          borderRadius: 6,
          child: TextField(
            controller: phoneEditingController,
            maxLength: 10,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
                hintText: "01.....",
                border: InputBorder.none,
                hintStyle: TextStyle(color: MyTheme.grey_153, fontSize: 12),
                counterText: ""),
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  Column buildShopAddress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_address,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          alignment: Alignment.center,
          backgroundColor: MyTheme.white,
          elevation: 5,
          height: 65,
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
          width: DeviceInfo(context).getWidth(),
          borderColor: MyTheme.light_grey,
          borderRadius: 6,
          child: TextField(
            controller: addressEditingController,
            decoration: InputDecoration.collapsed(
                hintText: "1348 Fancher Drive Dallas, TX 75225",
                hintStyle: TextStyle(color: MyTheme.grey_153, fontSize: 12)),
            maxLines: 6,
          ),
        ),
      ],
    );
  }

  Column buildShopOffer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Offer",
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          alignment: Alignment.center,
          backgroundColor: MyTheme.white,
          elevation: 5,
          height: 65,
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
          width: DeviceInfo(context).getWidth(),
          borderColor: MyTheme.light_grey,
          borderRadius: 6,
          child: TextField(
            controller: offerController,
            decoration: InputDecoration.collapsed(
                hintText: "Enter Todays offer here",
                hintStyle: TextStyle(color: MyTheme.grey_153, fontSize: 12)),
            maxLines: 6,
          ),
        ),
      ],
    );
  }

  Column buildShopName() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_name,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          backgroundColor: MyTheme.white,
          width: DeviceInfo(context).getWidth(),
          height: 45,
          borderRadius: 10,
          elevation: 5,
          child: TextField(
            controller: nameEditingController,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: "Filon Asset Store",
                borderColor: MyTheme.light_grey,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  Widget buildShopLogo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangText(context: context)
              .getLocal()
              .shop_general_setting_screen_shop_logo,
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        InkWell(
          onTap: () {
            chooseAndUploadImage(context);
          },
          child: MyWidget.customCardView(
              backgroundColor: MyTheme.white,
              width: DeviceInfo(context).getWidth(),
              height: 36,
              borderRadius: 6,
              elevation: 5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 14.0),
                    child: Text(
                      "Choose file",
                      style: TextStyle(fontSize: 12, color: MyTheme.grey_153),
                    ),
                  ),
                  Container(
                      alignment: Alignment.center,
                      height: 36,
                      width: 80,
                      decoration: BoxDecoration(
                          color: MyTheme.light_grey,
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(6),
                            topRight: Radius.circular(6),
                          )),
                      child: Text(
                        "Browse",
                        style: TextStyle(fontSize: 12, color: MyTheme.grey_153),
                      )),
                ],
              )),
        ),
        SizedBox(
          height: 6,
        ),
        Visibility(
            visible: avatar_original.isNotEmpty,
            child: MyWidget.customCardView(
              height: 120,
              width: 120,
              elevation: 5,
              backgroundColor: MyTheme.white,
              child: Stack(
                children: [
                  MyWidget.imageWithPlaceholder(
                      height: 120.0, width: 120.0, url: avatar_original),
                  Positioned(
                    child: InkWell(
                      onTap: () {
                        avatar_original = "";
                        _imageId = "";
                        setState(() {});
                      },
                      child: Icon(
                        Icons.close,
                        size: 15,
                        color: MyTheme.red,
                      ),
                    ),
                    top: 0,
                    right: 5,
                  ),
                ],
              ),
            )),
      ],
    );
  }

  loadingShow() {
    return showDialog(
        //barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          loadingContext = context;
          return AlertDialog(
              content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(
                width: 10,
              ),
              Text("${LangText(context: context).getLocal().common_loading}"),
            ],
          ));
        });
  }
}
