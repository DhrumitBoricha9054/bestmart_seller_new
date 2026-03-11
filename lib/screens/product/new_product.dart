import 'dart:convert';
import 'package:active_ecommerce_seller_app/const/app_style.dart';
import 'package:active_ecommerce_seller_app/const/dropdown_models.dart';
import 'package:active_ecommerce_seller_app/custom/buttons.dart';
import 'package:active_ecommerce_seller_app/custom/common_style.dart';
import 'package:active_ecommerce_seller_app/custom/decorations.dart';
import 'package:active_ecommerce_seller_app/custom/device_info.dart';
import 'package:active_ecommerce_seller_app/custom/input_decorations.dart';
import 'package:active_ecommerce_seller_app/custom/loading.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/data_model/product/attribut_model.dart';
import 'package:active_ecommerce_seller_app/data_model/product/custom_radio_model.dart';
import 'package:active_ecommerce_seller_app/data_model/product/vat_tax_model.dart';
import 'package:active_ecommerce_seller_app/data_model/sub_category_master.dart';
import 'package:active_ecommerce_seller_app/data_model/uploaded_file_list_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/product_repository.dart';
import 'package:active_ecommerce_seller_app/screens/uploads/upload_file.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_summernote/flutter_summernote.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:image_picker/image_picker.dart';
import 'package:substring_highlight/substring_highlight.dart';
import 'package:toast/toast.dart';

class NewProduct extends StatefulWidget {
  const NewProduct({Key? key}) : super(key: key);

  @override
  State<NewProduct> createState() => _NewProductState();
}

class _NewProductState extends State<NewProduct> {
  // double variables

  String _statAndEndTime = "Select Date";

  double mHeight = 0.0, mWidht = 0.0;
  int _selectedTabIndex = 0;
  bool isColorActive = false;
  bool isRefundable = false;
  bool isCashOnDelivery = false;
  bool isProductQuantityMultiply = false;
  bool isAskForPrice = false;

  // bool isFeatured = false;
  bool isTodaysDeal = false;

  List<CommonDropDownItem> categories = [];
  List<SubCategoryDetails> subCategoryList = [];
  List<CommonDropDownItem> brands = [];
  List<VatTaxViewModel> vatTaxList = [];
  List<CommonDropDownItem> videoType = [];
  List<CommonDropDownItem> addToFlashType = [];
  List<CommonDropDownItem> discountTypeList = [];
  List<CommonDropDownItem> colorList = [];
  List<CommonDropDownItem> selectedColors = [];
  List<AttributesModel> attribute = [];
  List<AttributesModel> selectedAttributes = [];
  List<VariationModel> productVariations = [];
  List<CustomRadioModel> shippingConfigurationList = [];
  List<CustomRadioModel> stockVisibilityStateList = [];
  CustomRadioModel? selectedShippingConfiguration;
  CustomRadioModel? selectedstockVisibilityState;
  TextEditingController _searchProductController = TextEditingController();

  CommonDropDownItem? selectedCategory;
  SubCategoryDetails? selectedSubCategory;
  CommonDropDownItem? selectedBrand;

  CommonDropDownItem? selectedVideoType;
  CommonDropDownItem? selectedAddToFlashType;
  CommonDropDownItem? selectedFlashDiscountType;
  CommonDropDownItem? selectedProductDiscountType;
  CommonDropDownItem? selectedColor;
  AttributesModel? selectedAttribute;
  String searchQuery = "";

  //Product value

  String? productName,
      categoryId,
      brandId,
      unit,
      weight,
      minQuantity,
      refundable,
      barcode,
      photos,
      thumbnailImg,
      videoProvider,
      videoLink,
      colorsActive,
      unitPrice,
      dateRange,
      discount,
      discountType,
      currentStock,
      sku,
      externalLink,
      externalLinkBtn,
      description,
      pdf,
      metaTitle,
      metaDescription,
      metaImg,
      shippingType,
      flatShippingCost,
      lowStockQuantity,
      stockVisibilityState,
      cashOnDelivery,
      estShippingDays,
      button;
  var tagMap = [];
  List<String>? tags = [],
      colors,
      choiceAttributes,
      choiceNo,
      choice,
      choiceOptions2,
      choiceOptions1,
      taxId,
      tax,
      taxType;

  Map choice_options = Map();

  ImagePicker pickImage = ImagePicker();

  List<FileInfo> productGalleryImages = [];
  FileInfo? thumbnailImage;
  FileInfo? metaImage;
  FileInfo? pdfDes;

  DateTimeRange dateTimeRange =
      DateTimeRange(start: DateTime.now(), end: DateTime.now());

  //Edit text controller
  TextEditingController productNameEditTextController = TextEditingController();
  TextEditingController unitEditTextController = TextEditingController();

  TextEditingController metaTitleEditTextController = TextEditingController();
  TextEditingController metaDescriptionEditTextController =
      TextEditingController();
  TextEditingController unitPriceEditTextController = TextEditingController();
  TextEditingController productQuantityEditTextController =
      TextEditingController(text: "0");

  TextEditingController _TextEditTextController = TextEditingController();

  GlobalKey<FlutterSummernoteState> productDescriptionKey = GlobalKey();

  getCategories() async {
    var categoryResponse = await ProductRepository().getCategoryRes();
    print(categoryResponse.categories?.length);
    categoryResponse.categories?.forEach((element) {
      categories.addAll([
        CommonDropDownItem(key: "${element.id}", value: element.name),
      ]);
    });
    if (categories.isNotEmpty) {
      selectedCategory = categories.first;
    }
    setState(() {});
  }

  getSubcategory() async {
    var categoryResponse = await ProductRepository().getSubCategoryResponse();
    if (categoryResponse.data != null &&
        (categoryResponse.data?.length ?? 0) > 0) {
      subCategoryList.addAll(categoryResponse.data ?? []);
    }
    subCategoryList.clear();
    SubCategoryMaster subCategoryMaster =
        SubCategoryMaster.fromJson(jsonDecode(categoryResponseSharedValue.$));
    subCategoryList.addAll(subCategoryMaster.data ?? []);
    setState(() {});
  }

  getBrands() async {
    var brandsRes = await ProductRepository().getBrandRes();
    brandsRes.data?.forEach((element) {
      brands.addAll([
        CommonDropDownItem(key: "${element.id}", value: element.name),
      ]);
    });
    setState(() {});
  }

  getColors() async {
    var colorRes = await ProductRepository().getColorsRes();
    colorRes.data?.forEach((element) {
      colorList.add(
          CommonDropDownItem(key: "${element.code}", value: "${element.name}"));
    });

    setState(() {});
  }

  getAttributes() async {
    var attributeRes = await ProductRepository().getAttributeRes();

    attributeRes.data?.forEach((element) {
      attribute.add(
        AttributesModel(
          CommonDropDownItem(key: "${element.id}", value: "${element.name}"),
          List.generate(
              element.values?.length ?? 0,
              (index) => CommonDropDownItem(
                  key: "${element.values?[index].id}",
                  value: "${element.values?[index].value}")),
          [],
          CommonDropDownItem(),
        ),
      );
    });

    // selectedCategory = categories.first;

    setState(() {});
  }

  setConstDropdownValues() {
    print("setConstDropdownValues plz come ------------------");
    videoType.addAll([
      CommonDropDownItem(
          key: "youtube",
          value:
              LangText(context: context).getLocal().product_add_screen_youtube),
      CommonDropDownItem(
          key: "dailymotion",
          value: LangText(context: context)
              .getLocal()
              .product_add_screen_dailymotion),
      CommonDropDownItem(
          key: "vimeo",
          value:
              LangText(context: context).getLocal().product_add_screen_vimeo),
    ]);
    selectedVideoType = videoType.first;

    addToFlashType.addAll([
      CommonDropDownItem(key: "key1", value: "value1"),
      CommonDropDownItem(key: "key2", value: "value2"),
      CommonDropDownItem(key: "key3", value: "value3"),
    ]);
    discountTypeList.addAll([
      CommonDropDownItem(key: "amount", value: "Flat"),
      CommonDropDownItem(key: "percent", value: "Percent"),
    ]);
    selectedProductDiscountType = discountTypeList.first;
    selectedFlashDiscountType = discountTypeList.first;
    // selectedCategory = categories.first;

    shippingConfigurationList.addAll([
      CustomRadioModel("Free Shipping", "free", true),
      CustomRadioModel("Flat Rate", "flat_rate", false),
    ]);
    stockVisibilityStateList.addAll([
      CustomRadioModel("Show Stock Quantity", "quantity", true),
      CustomRadioModel("Show Stock With Text Only", "text", false),
      CustomRadioModel("Hide Stock", "hide", false)
    ]);

    selectedShippingConfiguration = shippingConfigurationList.first;
    selectedstockVisibilityState = stockVisibilityStateList.first;

    setState(() {});
  }

  getTaxType() async {
    var taxRes = await ProductRepository().getTaxRes();

    taxRes.data?.forEach((element) {
      vatTaxList.add(
          VatTaxViewModel(VatTaxModel("${element.id}", "${element.name}"), [
        CommonDropDownItem(key: "amount", value: "Flat"),
        CommonDropDownItem(key: "percent", value: "Percent"),
      ]));
    });
  }

  fetchAll() {
    getCategories();
    getSubcategory();
    getBrands();
    getTaxType();
    getColors();
    getAttributes();
    //setConstDropdownValues();
  }

  pickGalleryImages() async {
    var tmp = productGalleryImages;
    List<FileInfo> images = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => UploadFile(
                  fileType: "image",
                  canSelect: true,
                  canMultiSelect: true,
                  prevData: tmp,
                )));
    // print(images != null);
    if (images != null) {
      productGalleryImages = images;
      setChange();
    }
  }

  Future<XFile?> pickSingleImage() async {
    return await pickImage.pickImage(source: ImageSource.gallery);
  }

  void createProductVariation() {
    productVariations.clear();

    if (selectedColors.isNotEmpty) {
      selectedColors.forEach((colors) {
        var colorName = colors.value;
        List<String> attributeList = generateAttributeVariation();
        if (attributeList.isNotEmpty) {
          attributeList.forEach((element) {
            productVariations.add(VariationModel(
              (colorName ?? '') + "-" + element,
              FileInfo(),
              TextEditingController(
                  text: unitPriceEditTextController.text.trim().toString()),
              TextEditingController(text: "0"),
              TextEditingController(),
              false,
            ));
          });
        } else {
          productVariations.add(VariationModel(
            colorName ?? '',
            FileInfo(),
            TextEditingController(
                text: unitPriceEditTextController.text.trim().toString()),
            TextEditingController(text: "0"),
            TextEditingController(),
            false,
          ));
        }
      });
    } else {
      List<String> attributeList = generateAttributeVariation();

      if (attributeList.isNotEmpty) {
        attributeList.forEach((element) {
          productVariations.add(VariationModel(
            element,
            FileInfo(),
            TextEditingController(
                text: unitPriceEditTextController.text.trim().toString()),
            TextEditingController(text: "10"),
            TextEditingController(),
            false,
          ));
        });
      }
    }
  }

  List<String> generateAttributeVariation() {
    var variationColumn = 1;

    selectedAttributes.forEach((element) {
      if (element.selectedAttributeItems.isNotEmpty) {
        variationColumn =
            variationColumn * element.selectedAttributeItems.length;
      }
    });

    List<String> mList = [];

    for (int i = 0; i < selectedAttributes.length; i++) {
      for (int j = 0;
          j < selectedAttributes[i].selectedAttributeItems.length;
          j++) {
        if (i == 0) {
          for (int k = 0;
              k <
                  (variationColumn /
                      selectedAttributes[i].selectedAttributeItems.length);
              k++) {
            var value = selectedAttributes[i]
                    .selectedAttributeItems[j]
                    .value
                    ?.replaceAll(" ", "") ??
                "";
            mList.add(value);
          }
        } else {
          for (int l = j;
              l < mList.length;
              l = l + selectedAttributes[i].selectedAttributeItems.length) {
            String tmp = mList[l] +
                "-" +
                (selectedAttributes[i]
                        .selectedAttributeItems[j]
                        .value
                        ?.replaceAll(" ", "") ??
                    "");
            mList[l] = tmp;
          }
        }
      }
    }

    return mList;
  }

  void setProductPhotoValue() {
    List<String> photoIds = [];

    for (int i = 0; i < productGalleryImages.length; i++) {
      if (productGalleryImages[i].id != null) {
        photoIds.add(productGalleryImages[i].id.toString());
      }
    }

    photos = photoIds.join(',');
  }

  // setProductPhotoValue() {
  //   photos = "";
  //   for (int i = 0; i < productGalleryImages.length; i++) {
  //     if (i != (productGalleryImages.length - 1)) {
  //       photos += "${productGalleryImages[i].id},";
  //     } else {
  //       photos += "${productGalleryImages[i].id}";
  //     }
  //   }
  // }

  setColors() {
    colors = [];
    selectedColors.forEach((element) {
      colors?.add(element.key ?? '');
    });
  }

  setChoiceAtt() {
    choiceAttributes = [];
    choiceNo = [];
    choice = [];
    if (choice_options != null) choice_options.clear();

    selectedAttributes.forEach((element) {
      choiceAttributes?.add(element.name.key ?? '');
      choiceNo?.add(element.name.key ?? '');
      choice?.add(element.name.value ?? '');

      List<String> tmpValue = [];
      element.selectedAttributeItems.forEach((attributes) {
        tmpValue.add(attributes.value ?? '');
      });
      choice_options.addAll({"choice_options_${element.name.key}": tmpValue});
    });

    choiceAttributes?.sort();
  }

  setTaxes() {
    taxType = [];
    tax = [];
    taxId = [];
    vatTaxList.forEach((element) {
      taxId?.add(element.vatTaxModel?.id ?? '');
      tax?.add(element.amount?.text.trim().toString() ?? '');
      if (element.selectedItem != null)
        taxType?.add(element.selectedItem?.key ?? '');
    });
  }

  setProductValues() async {
    productName = productNameEditTextController.text.trim();
    categoryId = selectedSubCategory?.id.toString();

    if (selectedBrand != null) brandId = selectedBrand?.key;

    unit = unitEditTextController.text.trim();
    // weight = weightEditTextController.text.trim();
    // minQuantity = minimumEditTextController.text.trim();

    tagMap.clear();
    tags?.forEach((element) {
      tagMap.add(jsonEncode({"value": '$element'}));
    });
    // add product photo
    setProductPhotoValue();
    if (thumbnailImage != null) thumbnailImg = "${thumbnailImage?.id}";
    videoProvider = selectedVideoType?.key;
    //  videoLink = videoLinkEditTextController.text.trim().toString();
    //Set colors
    setColors();
    colorsActive = isColorActive ? "1" : "0";
    unitPrice = unitPriceEditTextController.text.trim().toString();
    dateRange =
        dateTimeRange.start.toString() + " to " + dateTimeRange.end.toString();
    //  discount = productDiscountEditTextController.text.trim().toString();
    discountType = selectedProductDiscountType?.key;
    currentStock = productVariations.isEmpty
        ? productQuantityEditTextController.text.trim().toString()
        : "0";
    // sku = productVariations.isEmpty
    //     ? skuEditTextController.text.trim().toString()
    //     : null;
    // externalLink = externalLinkEditTextController.text.trim().toString();
    // externalLinkBtn =
    //     externalLinkButtonTextEditTextController.text.trim().toString();

    if (productDescriptionKey.currentState != null) {
      description = await productDescriptionKey.currentState?.getText() ?? "";
      description = await productDescriptionKey.currentState?.getText() ?? "";
    }

    if (pdfDes != null) pdf = "${pdfDes?.id}";
    metaTitle = metaTitleEditTextController.text.trim().toString();
    metaDescription = metaDescriptionEditTextController.text.trim().toString();
    if (metaImage != null) metaImg = "${metaImage?.id}";
    shippingType = selectedShippingConfiguration?.key;
    // flatShippingCost =
    //     flatShippingCostTextEditTextController.text.trim().toString();
    // lowStockQuantity =
    //     lowStockQuantityTextEditTextController.text.trim().toString();
    stockVisibilityState = selectedstockVisibilityState?.key;
    cashOnDelivery = isCashOnDelivery ? "1" : "0";
    // estShippingDays = shippingDayEditTextController.text.trim().toString();
    // get taxes
    refundable = isRefundable ? "1" : "0";
    setTaxes();
  }

  bool requiredFieldVerification() {
    if (productNameEditTextController.text.trim().toString().isEmpty) {
      ToastComponent.showDialog("Product Name Required",
          context: context, gravity: Toast.center);
      return false;
    } else if (selectedSubCategory == null) {
      ToastComponent.showDialog("Product Category Required",
          context: context, gravity: Toast.center);
      return false;
    } else if (unitPriceEditTextController.text.isEmpty && !isAskForPrice) {
      ToastComponent.showDialog("Please enter product price",
          context: context, gravity: Toast.center);
      return false;
    } else if (description?.isEmpty ?? true) {
      ToastComponent.showDialog("Please enter product description",
          context: context, gravity: Toast.center);
      return false;
    } else if (productGalleryImages != null &&
        productGalleryImages.length == 0) {
      ToastComponent.showDialog("Please select product image",
          context: context, gravity: Toast.center);
      return false;
    } else if (thumbnailImg != null) {
      ToastComponent.showDialog("Please select thumbnail image",
          context: context, gravity: Toast.center);
      return false;
    }
    return true;
  }

  submitProduct(String button) async {
    description = await productDescriptionKey.currentState?.getText();

    if (!requiredFieldVerification()) {
      return;
    }
    Loading().show();
    await setProductValues();
    setChoiceAtt();
    Map postValue = Map();
    postValue.addAll({
      "name": productName,
      "category_id": categoryId,
      "brand_id": brandId,
      "unit": unit,
      "weight": /*weight*/ 0.00,
      "min_qty": /*minQuantity*/ 1,
      "tags": [tagMap.toString()],
      "photos": photos,
      "thumbnail_img": thumbnailImg,
      "video_provider": videoProvider,
      "video_link": videoLink,
      "colors": colors,
      "colors_active": colorsActive,
      "choice_attributes": choiceAttributes,
      "choice_no": choiceNo,
      "choice": choice
    });

    postValue.addAll(choice_options);
    if (refund_addon.$) {
      postValue.addAll({"refundable": refundable});
    }

    if (isAskForPrice) {
      postValue.addAll({"unit_price": "0", "ask_for_price": 1});
    } else {
      postValue.addAll({"unit_price": unitPrice});
    }

    postValue.addAll({
      "date_range": dateRange,
      "discount": discount,
      "discount_type": discountType,
      "current_stock": currentStock,
      "sku": sku,
      "external_link": externalLink,
      "external_link_btn": externalLinkBtn,
    });
    postValue.addAll(makeVariationMap());

    postValue.addAll({
      "description": description,
      "pdf": pdf,
      "meta_title": metaTitle,
      "meta_description": metaDescription,
      "meta_img": metaImg,
      "shipping_type": shippingType,
      "flat_shipping_cost": flatShippingCost,
      "low_stock_quantity": lowStockQuantity,
      "stock_visibility_state": stockVisibilityState,
      "cash_on_delivery": cashOnDelivery,
      "est_shipping_days": estShippingDays,
      "tax_id": taxId,
      "tax": tax,
      "tax_type": taxType,
      "button": button,
    });

    var postBody = jsonEncode(postValue);

    var response = await ProductRepository().addProductResponse(postBody);

    Loading().hide();
    if (response.result != null && (response.result ?? false)) {
      ToastComponent.showDialog(response.message ?? '',
          context: context, gravity: Toast.center);

      Navigator.pop(context);
    } else {
      dynamic errorMessages = response.message;
      if (errorMessages.runtimeType == String) {
        ToastComponent.showDialog(errorMessages,
            context: context, gravity: Toast.center);
      } else {
        ToastComponent.showDialog(errorMessages.join(","),
            context: context, gravity: Toast.center);
      }
    }
  }

  // Map makeVariationMap() {
  //   Map variation = Map();
  //   productVariations.forEach((element) {
  //     variation.addAll({
  //       "price_" + element.name.replaceAll(" ", "-") ?? '':
  //           element.priceEditTextController.text.trim().toString() ?? null,
  //       "sku_" + element.name.replaceAll(" ", "-"):
  //           element.skuEditTextController.text.trim().toString() ?? null,
  //       "qty_" + element.name.replaceAll(" ", "-"):
  //           element.quantityEditTextController.text.trim().toString() ?? null,
  //       "img_" + element.name.replaceAll(" ", "-"):
  //           element.photo == null ? null : element.photo.id,
  //     });
  //   });
  //   return variation;
  // }

  Map<String, dynamic> makeVariationMap() {
    Map<String, dynamic> variation = {};

    productVariations.forEach((element) {
      String name = element.name ?? ''; // Ensure name is not null
      String formattedName = name.replaceAll(" ", "-");

      variation.addAll({
        "price_" + formattedName:
            element.priceEditTextController.text.trim().toString(),
        "sku_" + formattedName:
            element.skuEditTextController.text.trim().toString(),
        "qty_" + formattedName:
            element.quantityEditTextController.text.trim().toString(),
        "img_" + formattedName:
            element.photo.id, // Use safe navigation operator for nullable photo
      });
    });

    return variation;
  }

  @override
  void initState() {
    fetchAll();
    // TODO: implement initState
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setConstDropdownValues();
  }

  @override
  Widget build(BuildContext context) {
    mHeight = MediaQuery.of(context).size.height;
    mWidht = MediaQuery.of(context).size.width;
    Loading.setInstance(context);
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: buildAppBar(context),
        body: SingleChildScrollView(child: buildBodyContainer()),
        bottomNavigationBar: buildBottomAppBar(context),
      ),
    );
  }

  Widget buildBodyContainer() {
    return changeMainContent(_selectedTabIndex);
  }

  BottomAppBar buildBottomAppBar(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              color: MyTheme.app_accent_color.withOpacity(0.7),
              width: mWidht / 2,
              child: Buttons(context: context).generaleBtn(
                () async {
                  submitProduct("unpublish");
                },
                Text(
                  LangText(context: context)
                      .getLocal()
                      .product_add_screen_save_n_unpublished,
                  style: TextStyle(color: MyTheme.white),
                ),
                alignment: Alignment
                    .center, // Provide the required alignment parameter here
              ),
            ),
          ),
          Expanded(
            child: Container(
                color: MyTheme.app_accent_color,
                width: mWidht / 2,
                child: Buttons(context: context).generaleBtn(() async {
                  submitProduct("publish");
                },
                    Text(
                        LangText(context: context)
                            .getLocal()
                            .product_add_screen_save_n_publish,
                        style: TextStyle(color: MyTheme.white)),
                    alignment: Alignment.center)),
          )
        ],
      ),
    );
  }

  changeMainContent(int index) {
    switch (index) {
      case 0:
        return buildGeneral();
        break;
      case 1:
        return buildMedia();
        break;
      case 2:
        return buildPriceNStock();
        break;
      case 3:
        return buildSEO();
        break;
      case 4:
        return buildShipping();
        break;
      case 5:
        //return buildMarketing();
        break;
      default:
        return Container();
    }
  }

  Widget buildGeneral() {
    return buildTabViewItem(
        LangText(context: context)
            .getLocal()
            .product_add_screen_product_information,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildEditTextField(
              LangText(context: context)
                  .getLocal()
                  .product_add_screen_product_name,
              LangText(context: context)
                  .getLocal()
                  .product_add_screen_product_name_hint,
              productNameEditTextController,
              isMandatory: true,
            ),
            itemSpacer(),
            if (subCategoryList.isEmpty) ...[
              Text("Loading.......")
            ] else ...[
              getAsterStickLabel("Category"),
              SizedBox(
                height: 10.0,
              ),
              if (subCategoryList != null && subCategoryList.length > 0) ...[
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 4.0,
                          spreadRadius: 4.0,
                          offset: Offset.zero)
                    ],
                  ),
                  child: TypeAheadField<SubCategoryDetails>(
                    builder: (context, controller, focusNode) {
                      return TextFormField(
                        controller: _searchProductController,
                        focusNode: focusNode,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          hintText: "Search category here",
                          hintStyle:
                              TextStyle(fontSize: 14.0, color: Colors.grey),
                          filled: true,
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        onTap: () {
                          _searchProductController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: _searchProductController.text.length,
                          );
                        },
                      );
                    },
                    suggestionsCallback: (pattern) async {
                      if (pattern != null && pattern.length > 2) {
                        return await getSubCategoryName(pattern) ?? [];
                      }
                      return [];
                    },
                    itemBuilder: (context, suggestion) {
                      return Material(
                        child: ListTile(
                          title: Text(suggestion.name ?? ''),
                        ),
                      );
                    },
                    onSelected: (suggestion) {
                      selectedSubCategory = suggestion;
                      categoryId = selectedSubCategory?.id.toString();
                      _searchProductController.text = suggestion.name ?? '';
                    },
                  ),
                ),
                itemSpacer()
              ],
            ],
            buildPriceEditTextField(
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_unit_price,
                "",
                isEnabled: !isAskForPrice),
            itemSpacer(),
            InkWell(
              onTap: () {
                isAskForPrice = !isAskForPrice;
                setState(() {});
              },
              child: Row(
                children: [
                  Icon(isAskForPrice
                      ? Icons.check_box
                      : Icons.check_box_outline_blank),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text(
                    "Ask for price",
                    style:
                        TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10.0,
            ),
            buildGroupItems(
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_product_description,
                summerNote(LangText(context: context)
                    .getLocal()
                    .product_add_screen_description)),
            buildMedia(),
            itemSpacer(height: 20.0),
          ],
        ),
        true);
  }

  Widget buildVatTax(title, TextEditingController controller, onChangeDropDown,
      CommonDropDownItem selectedDropdown, List<CommonDropDownItem> iteams) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        children: [
          SizedBox(
            width: (mWidht / 2) - 25,
            child: buildEditTextField(title, "0", controller),
          ),
          Spacer(),
          _buildDropDownField("", (newValue) {
            onChangeDropDown(newValue);
            setChange();
          }, selectedDropdown, iteams, width: (mWidht / 2) - 25),
        ],
      ),
    );
  }

  Widget buildMedia() {
    return buildTabViewItem(
        LangText(context: context).getLocal().product_add_screen_product_Images,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            chooseGalleryImageField(),
            itemSpacer(),
            chooseSingleImageField(
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_thumbnail_image,
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_thumbnail_image_message,
                (onChosenImage) {
              thumbnailImage = onChosenImage;
              setChange();
            }, thumbnailImage),
            itemSpacer(),
          ],
        ),
        false);
  }

  Widget buildPriceNStock() {
    return buildTabViewItem(
        "",
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildPriceEditTextField(
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_unit_price,
                "0"),
          ],
        ),
        false);
  }

  Widget buildSEO() {
    return buildTabViewItem(
      LangText(context: context).getLocal().product_add_screen_seo,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildEditTextField(
            LangText(context: context).getLocal().product_add_screen_meta_title,
            LangText(context: context).getLocal().product_add_screen_meta_title,
            metaTitleEditTextController,
            isMandatory: false,
          ),
          itemSpacer(),
          buildGroupItems(
            LangText(context: context)
                .getLocal()
                .product_add_screen_description,
            Container(
              padding: EdgeInsets.all(8),
              height: 150,
              width: mWidht,
              decoration: MDecoration.decoration1(),
              child: TextField(
                controller: metaDescriptionEditTextController,
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLines: 50,
                enabled: true,
                style: TextStyle(fontSize: 12),
                decoration: InputDecoration.collapsed(
                  hintText: LangText(context: context)
                      .getLocal()
                      .product_add_screen_description,
                ),
              ),
            ),
          ),
          itemSpacer(),
          chooseSingleImageField(
            LangText(context: context).getLocal().product_add_screen_meta_image,
            "",
            (onChosenImage) {
              metaImage = onChosenImage;
              setChange();
            },
            metaImage, // Allow metaImage to be nullable
          ),
          itemSpacer()
        ],
      ),
      false,
    );
  }

  Widget buildShipping() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: AppStyles.itemMargin,
            right: AppStyles.itemMargin,
            top: AppStyles.itemMargin,
          ),
          child: Container(
            padding: EdgeInsets.all(AppStyles.itemMargin),
            decoration: MDecoration.decoration1(),
            child: buildGroupItems(
                LangText(context: context)
                    .getLocal()
                    .product_add_screen_shipping_configuration,
                Column(
                  children: [
                    Column(
                      children: List.generate(
                          shippingConfigurationList.length,
                          (index) => buildSwitchField(
                                  shippingConfigurationList[index].title,
                                  shippingConfigurationList[index].isActive,
                                  (changedValue) {
                                shippingConfigurationList.forEach((element) {
                                  if (element.key ==
                                      shippingConfigurationList[index].key) {
                                    shippingConfigurationList[index].isActive =
                                        true;
                                  } else {
                                    element.isActive = false;
                                  }
                                });
                                selectedShippingConfiguration =
                                    shippingConfigurationList[index];
                                setChange();
                                print(selectedShippingConfiguration?.key);
                              })),
                    ),
                    if (selectedShippingConfiguration?.key == "flat_rate")
                      Row(
                        children: [
                          Text(LangText(context: context)
                              .getLocal()
                              .product_add_screen_shipping_cost),
                        ],
                      )
                  ],
                )),
          ),
        ),
      ],
    );
  }

  Widget buildTabViewItem(String title, Widget children, bool isPadding) {
    return Padding(
      padding: !isPadding
          ? EdgeInsets.only(
              top: AppStyles.itemMargin,
            )
          : EdgeInsets.only(
              left: AppStyles.itemMargin,
              right: AppStyles.itemMargin,
              top: AppStyles.itemMargin,
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(
              title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: MyTheme.font_grey),
            ),
          const SizedBox(
            height: 16,
          ),
          children,
        ],
      ),
    );
  }

  Widget buildAttributeModelView(
      index,
      attributeName,
      List<CommonDropDownItem> attributesValues,
      selectedValue,
      dynamic onchange,
      dynamic remove) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
                width: mWidht * 0.15, child: buildFieldTitle(attributeName)),
            Container(
              width: mWidht * 0.6,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: MDecoration.decoration1(),
              child: DropdownButton<CommonDropDownItem>(
                isDense: true,
                underline: Container(),
                isExpanded: true,
                onChanged: (CommonDropDownItem? value) {
                  onchange(value);
                },
                icon: const Icon(Icons.arrow_drop_down),
                value: selectedValue,
                items: attributesValues
                    .map(
                      (value) => DropdownMenuItem<CommonDropDownItem>(
                        value: value,
                        child: Text(
                          value.value ?? '',
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Container(
              width: mWidht * 0.10,
              child: IconButton(
                  onPressed: () {
                    remove(index);
                  },
                  icon: Icon(
                    Icons.delete,
                    color: MyTheme.red,
                  )),
            )
          ],
        ),
        SizedBox(
          height: 10,
        ),
        buildShowSelectedOptions(
            selectedAttributes[index].selectedAttributeItems, (deleteIndex) {
          selectedAttributes[index]
              .selectedAttributeItems
              .removeAt(deleteIndex);
          setChange();
          createProductVariation();
        })
      ],
    );
  }

  Widget buildGroupItems(groupTitle, Widget children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildGroupTitle(groupTitle),
        itemSpacer(height: 14.0),
        children,
      ],
    );
  }

  Widget buildGroupTitle(String title) {
    return getAsterStickLabel(title);
  }

  Widget chooseGalleryImageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getAsterStickLabel(LangText(context: context)
                .getLocal()
                .product_add_screen_gallery_images),
            SizedBox(
              height: 10,
            ),
            TextButton(
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
                padding: EdgeInsets.zero,
              ),
              onPressed: () {
                pickGalleryImages();
              },
              child: MyWidget().myContainer(
                  width: DeviceInfo(context).getWidth(),
                  height: 46,
                  borderRadius: 6.0,
                  borderColor: MyTheme.light_grey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 14.0),
                        child: Text(
                          "Choose file",
                          style:
                              TextStyle(fontSize: 12, color: MyTheme.grey_153),
                        ),
                      ),
                      Container(
                          alignment: Alignment.center,
                          height: 46,
                          width: 80,
                          color: MyTheme.light_grey,
                          child: Text(
                            "Browse",
                            style: TextStyle(
                                fontSize: 12, color: MyTheme.grey_153),
                          )),
                    ],
                  )),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          LangText(context: context)
              .getLocal()
              .product_add_screen_gallery_image_message,
          style: TextStyle(fontSize: 8, color: MyTheme.grey_153),
        ),
        SizedBox(
          height: 10,
        ),
        if (productGalleryImages.isNotEmpty)
          Wrap(
            children: List.generate(
              productGalleryImages.length,
              (index) => Stack(
                children: [
                  MyWidget.imageWithPlaceholder(
                      height: 60.0,
                      width: 60.0,
                      url: productGalleryImages[index].url),
                  Positioned(
                    top: 0,
                    right: 5,
                    child: Container(
                      height: 15,
                      width: 15,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: MyTheme.white),
                      child: InkWell(
                        onTap: () {
                          print(index);
                          productGalleryImages.removeAt(index);
                          setState(() {});
                        },
                        child: Icon(
                          Icons.close,
                          size: 12,
                          color: MyTheme.red,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget chooseSingleImageField(String title, String shortMessage,
      dynamic onChosenImage, FileInfo? selectedFile) {
    // Make selectedFile nullable
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        getAsterStickLabel(title),
        SizedBox(height: 10),
        imageField(shortMessage, onChosenImage, selectedFile ?? FileInfo())
      ],
    );
  }

  // Widget chooseSingleImageField(String title, String shortMessage,
  //     dynamic onChosenImage, FileInfo selectedFile) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           getAsterStickLabel(title),
  //           SizedBox(
  //             height: 10,
  //           ),
  //           imageField(shortMessage, onChosenImage, selectedFile)
  //         ],
  //       ),
  //     ],
  //   );
  // }

  Widget chooseSingleFileField(String title, String shortMessage,
      dynamic onChosenFile, FileInfo selectedFile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                  fontSize: 12,
                  color: MyTheme.font_grey,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 10,
            ),
            fileField("document", shortMessage, onChosenFile, selectedFile)
          ],
        ),
      ],
    );
  }

  Widget buildShowSelectedOptions(
      List<CommonDropDownItem> options, dynamic remove) {
    return SizedBox(
      width: DeviceInfo(context).getWidth() - 34,
      child: Wrap(
        children: List.generate(
            options.length,
            (index) => Container(
                decoration: BoxDecoration(
                    color: MyTheme.white,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(width: 2, color: MyTheme.grey_153)),
                constraints: BoxConstraints(
                    maxWidth: (DeviceInfo(context).getWidth() - 50) / 4),
                margin: const EdgeInsets.only(right: 5, bottom: 5),
                child: Stack(
                  children: [
                    Container(
                        padding: const EdgeInsets.only(
                            left: 10, right: 20, top: 5, bottom: 5),
                        constraints: BoxConstraints(
                            maxWidth:
                                (DeviceInfo(context).getWidth() - 50) / 4),
                        child: Text(
                          options[index].value.toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        )),
                    Positioned(
                      right: 2,
                      child: InkWell(
                        onTap: () {
                          remove(index);
                        },
                        child: Icon(Icons.highlight_remove,
                            size: 15, color: MyTheme.red),
                      ),
                    )
                  ],
                ))),
      ),
    );
  }

  Widget imageField(
      String shortMessage, dynamic onChosenImage, FileInfo selectedFile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          style: TextButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            padding: EdgeInsets.zero,
          ),
          onPressed: () async {
            // XFile chooseFile = await pickSingleImage();
            List<FileInfo> chooseFile = await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => UploadFile(
                          fileType: "image",
                          canSelect: true,
                        )));
            print("chooseFile.url");
            print(chooseFile.first.url);
            if (chooseFile.isNotEmpty) {
              onChosenImage(chooseFile.first);
            }
          },
          child: MyWidget().myContainer(
            width: DeviceInfo(context).getWidth(),
            height: 46,
            borderRadius: 6.0,
            borderColor: MyTheme.light_grey,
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
                  height: 46,
                  width: 80,
                  color: MyTheme.light_grey,
                  child: Text(
                    "Browse",
                    style: TextStyle(fontSize: 12, color: MyTheme.grey_153),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (shortMessage.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Text(
                shortMessage,
                style: TextStyle(fontSize: 8, color: MyTheme.grey_153),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        if (selectedFile != null)
          Stack(
            fit: StackFit.passthrough,
            clipBehavior: Clip.antiAlias,
            alignment: Alignment.bottomCenter,
            children: [
              SizedBox(
                height: 60,
                width: 70,
              ),
              MyWidget.imageWithPlaceholder(
                  // border: Border.all(width: 0.5, color: MyTheme.light_grey),
                  radius: BorderRadius.circular(5),
                  height: 50.0,
                  width: 50.0,
                  url: selectedFile.url),
              Positioned(
                top: 3,
                right: 2,
                child: Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: MyTheme.light_grey),
                  child: InkWell(
                    onTap: () {
                      onChosenImage(null);
                    },
                    child: Icon(
                      Icons.close,
                      size: 12,
                      color: MyTheme.red,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget getAsterStickLabel(String? label) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
              text: label,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: MyTheme.font_grey)),
          TextSpan(
              text: ' *',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: MyTheme.red)),
        ],
      ),
    );
  }

  Widget fileField(String fileType, String shortMessage, dynamic onChosenFile,
      FileInfo selectedFile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          onPressed: () async {
            // XFile chooseFile = await pickSingleImage();
            List<FileInfo> chooseFile = await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => UploadFile(
                          fileType: fileType,
                          canSelect: true,
                        )));
            print("chooseFile.url");
            print(chooseFile.first.url);
            if (chooseFile.isNotEmpty) {
              onChosenFile(chooseFile.first);
            }
          },
          child: MyWidget().myContainer(
            width: DeviceInfo(context).getWidth(),
            height: 46,
            borderRadius: 6.0,
            borderColor: MyTheme.light_grey,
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
                  height: 46,
                  width: 80,
                  color: MyTheme.light_grey,
                  child: Text(
                    "Browse",
                    style: TextStyle(fontSize: 12, color: MyTheme.grey_153),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        if (shortMessage.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shortMessage,
                style: TextStyle(fontSize: 8, color: MyTheme.grey_153),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        if (selectedFile != null)
          Stack(
            children: [
              Container(
                padding: EdgeInsets.all(3),
                height: 40,
                alignment: Alignment.center,
                width: 40,
                decoration: BoxDecoration(
                  color: MyTheme.grey_153,
                ),
                child: Text(
                  '${selectedFile.fileOriginalName ?? ''}.${selectedFile.extension ?? ''}',
                  style: TextStyle(fontSize: 9, color: MyTheme.white),
                ),
              ),
              Positioned(
                top: 0,
                right: 5,
                child: Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: MyTheme.white),
                  // remove the selected file button
                  child: InkWell(
                    onTap: () {
                      onChosenFile(null);
                    },
                    child: Icon(
                      Icons.close,
                      size: 12,
                      color: MyTheme.red,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  summerNote(title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   title,
        //   style: const TextStyle(
        //       fontSize: 12,
        //       fontWeight: FontWeight.bold,
        //       color: MyTheme.font_grey),
        // ),
        // const SizedBox(
        //   height: 10,
        // ),
        Container(
          height: 250,
          width: mWidht,
          child: FlutterSummernote(
              showBottomToolbar: false,
              hint: "Your text here...",
              returnContent: (text) {
                description = text;
                print("description 11 $description");
              },
              key: productDescriptionKey),
        ),
      ],
    );
  }

  Widget smallTextForMessage(String txt) {
    return Text(
      txt,
      style: TextStyle(fontSize: 8, color: MyTheme.grey_153),
    );
  }

  setChange() {
    setState(() {});
  }

  Widget itemSpacer({double height = 24}) {
    return SizedBox(
      height: height,
    );
  }

  Widget _buildDropDownField(String title, dynamic onchange,
      CommonDropDownItem selectedValue, List<CommonDropDownItem> itemList,
      {bool isMandatory = false, double? width}) {
    return buildCommonSingleField(
        title, _buildDropDown(onchange, selectedValue, itemList, width: width),
        isMandatory: isMandatory);
  }

  Widget _buildDropDown(dynamic onchange, CommonDropDownItem selectedValue,
      List<CommonDropDownItem> itemList,
      {double? width}) {
    return Container(
      height: 46,
      width: width ?? mWidht,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: MDecoration.decoration1(),
      child: DropdownButton<CommonDropDownItem>(
        menuMaxHeight: 300,
        isDense: true,
        underline: Container(),
        isExpanded: true,
        onChanged: (CommonDropDownItem? value) {
          onchange(value);
        },
        icon: const Icon(Icons.arrow_drop_down),
        value: selectedValue,
        items: itemList
            .map(
              (value) => DropdownMenuItem<CommonDropDownItem>(
                value: value,
                child: Text(
                  value.value ?? '',
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildColorDropDown(dynamic onchange, CommonDropDownItem selectedValue,
      List<CommonDropDownItem> itemList,
      {double? width}) {
    return Container(
      height: 46,
      width: width ?? mWidht,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: MDecoration.decoration1(),
      child: DropdownButton<CommonDropDownItem>(
        menuMaxHeight: 300,
        isDense: true,
        underline: Container(),
        isExpanded: true,
        onChanged: (CommonDropDownItem? value) {
          onchange(value);
        },
        icon: const Icon(Icons.arrow_drop_down),
        value: selectedValue,
        items: itemList
            .map(
              (value) => DropdownMenuItem<CommonDropDownItem>(
                value: value,
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                          // color: Color(int.parse(value.key?.replaceAll("#", "0xFF"))),
                          color: Color(int.parse(
                              value.key?.replaceAll("#", "0xFF") ??
                                  '0xFF000000')), // Handle nullability
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    Text(
                      value.value ?? '',
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildFlatDropDown(String title, dynamic onchange,
      CommonDropDownItem selectedValue, List<CommonDropDownItem> itemList,
      {bool isMandatory = false, double? width}) {
    return buildCommonSingleField(
        title,
        Container(
          height: 46,
          width: width ?? mWidht,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: MyTheme.app_accent_color_extra_light),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: DropdownButton<CommonDropDownItem>(
            isDense: true,
            underline: Container(),
            isExpanded: true,
            onChanged: (value) {
              onchange(value);
            },
            icon: const Icon(Icons.arrow_drop_down),
            value: selectedValue,
            items: itemList
                .map(
                  (value) => DropdownMenuItem<CommonDropDownItem>(
                    value: value,
                    child: Text(
                      value.value ?? '',
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        isMandatory: isMandatory);
  }

  Widget buildEditTextField(
      String title, String hint, TextEditingController textEditingController,
      {isMandatory = false}) {
    return Container(
      child: buildCommonSingleField(
        title,
        MyWidget.customCardView(
          backgroundColor: MyTheme.white,
          elevation: 5,
          width: DeviceInfo(context).getWidth(),
          height: 46,
          borderRadius: 10,
          child: TextField(
            controller: textEditingController,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: hint,
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
        isMandatory: isMandatory,
      ),
    );
  }

  Widget buildTagsEditTextField(
      String title, String hint, TextEditingController textEditingController,
      {isMandatory = false}) {
    //textEditingController.buildTextSpan(context: context, withComposing: true);
    return buildCommonSingleField(
      title,
      Container(
        padding: EdgeInsets.only(top: 14, bottom: 10, left: 14, right: 14),
        alignment: Alignment.centerLeft,
        constraints: BoxConstraints(
          minWidth: DeviceInfo(context).getWidth(),
          minHeight: 46,
        ),
        decoration: MDecoration.decoration1(),
        child: Wrap(
          alignment: WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          runAlignment: WrapAlignment.start,
          clipBehavior: Clip.antiAlias,
          children: List.generate((tags?.length ?? 0) + 1, (index) {
            if (index == tags?.length) {
              return TextField(
                onSubmitted: (string) {
                  var tag = textEditingController.text
                      .trim()
                      .replaceAll(",", "")
                      .toString();
                  print("tag empty ${tag.isEmpty}");
                  if (tag.isNotEmpty) addTag(tag);
                },
                onChanged: (string) {
                  if (string.trim().contains(",")) {
                    var tag = string.trim().replaceAll(",", "").toString();
                    print("tag empty ${tag.isEmpty}");

                    if (tag.isNotEmpty) addTag(tag);
                  }
                },
                controller: textEditingController,
                keyboardType: TextInputType.text,
                maxLines: 1,
                style: TextStyle(fontSize: 16),
                decoration: InputDecoration.collapsed(
                        hintText: "Type and hit submit",
                        hintStyle: TextStyle(fontSize: 12))
                    .copyWith(constraints: BoxConstraints(maxWidth: 150)),
              );
            }
            return Container(
                decoration: BoxDecoration(
                    color: MyTheme.white,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(width: 2, color: MyTheme.grey_153)),
                constraints: BoxConstraints(
                    maxWidth: (DeviceInfo(context).getWidth() - 50) / 4),
                margin: const EdgeInsets.only(right: 5, bottom: 5),
                child: Stack(
                  fit: StackFit.loose,
                  children: [
                    Container(
                        padding: const EdgeInsets.only(
                            left: 10, right: 20, top: 5, bottom: 5),
                        constraints: BoxConstraints(
                            maxWidth:
                                (DeviceInfo(context).getWidth() - 50) / 4),
                        child: Text(
                          tags?[index].toString() ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        )),
                    Positioned(
                      right: 2,
                      child: InkWell(
                        onTap: () {
                          tags?.removeAt(index);
                          setChange();
                        },
                        child: Icon(Icons.highlight_remove,
                            size: 15, color: MyTheme.red),
                      ),
                    )
                  ],
                ));
          }),
        ),
      ),
      isMandatory: isMandatory,
    );
  }

  addTag(String string) {
    if (string.trim().isNotEmpty) {
      tags?.add(string.trim());
    }
    //tagEditTextController.clear();
    setChange();
  }

  Widget buildPriceEditTextField(String title, String hint,
      {isMandatory = false, bool isEnabled = true}) {
    return Container(
      child: buildCommonSingleField(
        title,
        MyWidget.customCardView(
          backgroundColor: MyTheme.white,
          elevation: 5,
          width: DeviceInfo(context).getWidth(),
          height: 46,
          borderRadius: 10,
          child: TextField(
            controller: unitPriceEditTextController,
            enabled: isEnabled,
            onChanged: (string) {
              createProductVariation();
            },
            keyboardType: TextInputType.number,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: hint,
                fillColor:
                    isAskForPrice ? MyTheme.grey_153 : MyTheme.shimmer_base,
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
        isMandatory: isMandatory,
      ),
    );
  }

  Widget buildFlatEditTextField(
      String title, String hint, TextEditingController textEditingController,
      {isMandatory = false}) {
    return Container(
      child: buildCommonSingleField(
        title,
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: MyTheme.app_accent_color_extra_light),
          width: DeviceInfo(context).getWidth(),
          height: 45,
          child: TextField(
            controller: textEditingController,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: hint,
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
        isMandatory: isMandatory,
      ),
    );
  }

  buildCommonSingleField(title, Widget child, {isMandatory = false}) {
    return Column(
      children: [
        Row(
          children: [
            buildFieldTitle(title),
            if (isMandatory)
              Text(
                " *",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: MyTheme.red),
              ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        child,
      ],
    );
  }

  Widget buildFieldTitle(String title) {
    return getAsterStickLabel(title);
  }

  variationViewModel(int index) {
    return buildExpansionTile(index, (onExpand) {
      productVariations[index].isExpended = onExpand;
      setChange();
    }, productVariations[index].isExpended);
  }

  buildExpansionTile(int index, dynamic onExpand, isExpanded) {
    return Container(
      height: isExpanded
          ? productVariations[index].photo == null
              ? 274
              : 334
          : 100,
      decoration: MDecoration.decoration1(),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.center,
            width: 20,
            height: 20,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: MyTheme.light_grey),
            constraints: BoxConstraints(),
            child: IconButton(
              splashRadius: 5,
              splashColor: MyTheme.noColor,
              constraints: BoxConstraints(),
              iconSize: 12,
              padding: EdgeInsets.zero,
              onPressed: () {
                isExpanded = !isExpanded;
                onExpand(isExpanded);
              },
              icon: Image.asset(
                isExpanded ? "assets/icon/remove.png" : "assets/icon/add.png",
                color: MyTheme.red,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 14.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        width: (mWidht / 3),
                        child: Text(
                          productVariations[index].name ?? '',
                          style: MyTextStyle.smallFontSize()
                              .copyWith(color: MyTheme.font_grey),
                        )),
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: MyTheme.app_accent_color_extra_light),
                      width: (mWidht / 3),
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller:
                            productVariations[index].priceEditTextController,
                        decoration: InputDecorations.buildInputDecoration_1(
                            hint_text: "0",
                            borderColor: MyTheme.noColor,
                            hintTextColor: MyTheme.grey_153),
                      ),
                    )
                  ],
                ),
                if (isExpanded)
                  Column(
                    children: [
                      itemSpacer(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                              width: 80,
                              child: Text(
                                LangText(context: context)
                                    .getLocal()
                                    .product_add_screen_sku,
                                style: MyTextStyle.smallFontSize()
                                    .copyWith(color: MyTheme.font_grey),
                              )),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: MyTheme.white),
                            width: (mWidht * 0.6),
                            child: TextField(
                              controller: productVariations[index]
                                  .skuEditTextController,
                              decoration:
                                  InputDecorations.buildInputDecoration_1(
                                      fillColor: MyTheme.noColor,
                                      hint_text: "sku",
                                      borderColor: MyTheme.grey_153,
                                      hintTextColor: MyTheme.grey_153),
                            ),
                          )
                        ],
                      ),
                      itemSpacer(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 80,
                            child: Text(
                              LangText(context: context)
                                  .getLocal()
                                  .product_add_screen_quantity,
                              style: MyTextStyle.smallFontSize()
                                  .copyWith(color: MyTheme.font_grey),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: MyTheme.white),
                            width: (mWidht * 0.6),
                            child: TextField(
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[0-9]'))
                              ],
                              keyboardType: TextInputType.number,
                              controller: productVariations[index]
                                  .quantityEditTextController,
                              decoration:
                                  InputDecorations.buildInputDecoration_1(
                                      fillColor: MyTheme.noColor,
                                      hint_text: "0",
                                      borderColor: MyTheme.grey_153,
                                      hintTextColor: MyTheme.grey_153),
                            ),
                          )
                        ],
                      ),
                      itemSpacer(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14.0),
                            child: Text(
                              LangText(context: context)
                                  .getLocal()
                                  .common_photo,
                              style: MyTextStyle.smallFontSize()
                                  .copyWith(color: MyTheme.font_grey),
                            ),
                          ),
                          SizedBox(
                            width: (mWidht * 0.6),
                            child: imageField("", (onChosenImage) {
                              productVariations[index].photo = onChosenImage;
                              setChange();
                            }, productVariations[index].photo),
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  buildSwitchField(String title, value, onChanged, {isMandatory = false}) {
    return Row(
      children: [
        if (title.isNotEmpty) buildFieldTitle(title),
        if (isMandatory)
          Text(
            " *",
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold, color: MyTheme.red),
          ),
        const Spacer(),
        Container(
          height: 30,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: MyTheme.green,
          ),
        ),
      ],
    );
  }

  Future<DateTimeRange?> _buildPickDate() async {
    DateTimeRange? p;
    p = await showDateRangePicker(
        context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime.utc(2050),
        builder: (context, child) {
          return Container(
            width: 500,
            height: 500,
            child: DateRangePickerDialog(
              initialDateRange:
                  DateTimeRange(start: DateTime.now(), end: DateTime.now()),
              saveText: "Select",
              initialEntryMode: DatePickerEntryMode.calendarOnly,
              firstDate: DateTime.now(),
              lastDate: DateTime.utc(2050),
            ),
          );
        });

    return p;
  }

  Widget buildTapBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          buildTopTapBarItem(
              LangText(context: context).getLocal().product_add_screen_general,
              0),
          tabBarDivider(),
          buildTopTapBarItem(
              LangText(context: context).getLocal().product_add_screen_media,
              1),
          tabBarDivider(),
          buildTopTapBarItem(
              LangText(context: context)
                  .getLocal()
                  .product_add_screen_price_n_Stock,
              2),
          tabBarDivider(),
          buildTopTapBarItem(
              LangText(context: context).getLocal().product_add_screen_seo, 3),
          tabBarDivider(),
          buildTopTapBarItem(
              LangText(context: context).getLocal().product_add_screen_shipping,
              4),
        ],
      ),
    );
  }

  Widget tabBarDivider() {
    return const SizedBox(
      width: 1,
      height: 50,
    );
  }

  Container buildTopTapBarItem(String text, int index) {
    return Container(
        height: 50,
        width: 100,
        color: _selectedTabIndex == index
            ? MyTheme.app_accent_color
            : MyTheme.app_accent_color.withOpacity(0.5),
        child: Buttons(context: context).generaleBtn(() {
          _selectedTabIndex = index;
          setState(() {});
        },
            Text(
              text,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: MyTheme.white),
            ),
            alignment: Alignment.center));
  }

  buildAppBar(BuildContext context) {
    return AppBar(
      leadingWidth: 0.0,
      centerTitle: false,
      elevation: 0.0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            child: IconButton(
              splashRadius: 15,
              padding: EdgeInsets.all(0.0),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Image.asset(
                'assets/icon/back_arrow.png',
                height: 20,
                width: 20,
                color: MyTheme.app_accent_color,
                //color: MyTheme.dark_grey,
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Text(
            LangText(context: context)
                .getLocal()
                .product_screen_add_new_product,
            style: MyTextStyle().appbarText(),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      // bottom: PreferredSize(
      //   preferredSize: Size(mWidht, 50),
      //   child: buildTapBar(),
      // ),
    );
  }

  Future<List<SubCategoryDetails>> getSubCategoryName(
      String subCategoryName) async {
    List<SubCategoryDetails> subList = [];
    subCategoryList.forEach((element) {
      if (element.name?.toLowerCase().contains(subCategoryName.toLowerCase()) ??
          false) {
        subList.add(element);
      }
    });
    return subList;
  }
}

class VariationModel {
  String? name;

  FileInfo photo;
  TextEditingController priceEditTextController,
      quantityEditTextController,
      skuEditTextController;
  bool isExpended;

  VariationModel(
      this.name,
      //this.id,
      this.photo,
      this.priceEditTextController,
      this.quantityEditTextController,
      this.skuEditTextController,
      this.isExpended);
}

class Tags {
  static List<String> tags = [];

  static toJson() {
    Map<String, String> map = {};

    tags.forEach((element) {
      map.addAll({"value": element});
    });

    return map;
  }

  static string() {
    return jsonEncode(toJson());
  }
}
