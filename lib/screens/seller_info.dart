import 'package:active_ecommerce_seller_app/data_model/verify_coupon_master.dart';
import 'package:active_ecommerce_seller_app/helpers/common_utils.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/repositories/product_repository.dart';
import 'package:flutter/material.dart';
import '../custom/input_decorations.dart';
import '../custom/localization.dart';
import '../my_theme.dart';

class SellerInfoView extends StatefulWidget {
  final String? packageId;
  final String? price;
  Function(String, String, String, String, String, String,String)? onMakePayment;

  SellerInfoView({this.packageId, this.price, this.onMakePayment});

  @override
  State<SellerInfoView> createState() => _SellerInfoViewState();
}

class _SellerInfoViewState extends State<SellerInfoView> {
  TextEditingController _nameController = TextEditingController(text: "");
  TextEditingController _phoneController = TextEditingController(text: "+91");
  TextEditingController _emailController = TextEditingController(text: "");
  TextEditingController _gstController = TextEditingController(text: "");
  TextEditingController _companyName = TextEditingController(text: "");
  TextEditingController _referalCodeController =
      TextEditingController(text: "");

  bool checkValidGstNumber(String gstNumber) {
    // [0-9]{2}[A-Z]{3}[ABCFGHLJPTF]{1}[A-Z]{1}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}

    final bool emailValid = RegExp(
            r"[0-9]{2}[A-Z]{3}[ABCFGHLJPTF]{1}[A-Z]{1}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}")
        .hasMatch(gstNumber);

    return emailValid;
  }

  TextEditingController _couponcodeController = TextEditingController(text: "");
  bool isAddGst = false;
  bool haveRefferalCode = false;
  bool haveCouponCode = false;

  String errorMessage = "";
  bool isErrorMessage = false;

  int totalAmount = 0;

  bool isCouponApplied = false;

  double couponDoscunt = 0.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () async {
      _nameController.text = shop_name.$;

      await seller_phone.load();
      _phoneController.text = seller_phone.$;


      _emailController.text = seller_email.$;
      totalAmount = getTotalAmount();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      child: buildProfileForm(context),
    );
  }

  buildProfileForm(context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                " Plan Details",
                style: TextStyle(
                    color: MyTheme.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              LangText(context: context).getLocal().profile_edit_screen_name,
              style: TextStyle(
                  color: MyTheme.app_accent_color, fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              height: 36,
              child: TextField(
                controller: _nameController,
                autofocus: false,
                decoration: InputDecorations.buildInputDecoration_1(
                    hintTextColor: MyTheme.light_grey, hint_text: "Enter Your Name"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              "Email",
              style: TextStyle(
                  color: MyTheme.app_accent_color, fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              height: 36,
              child: TextField(
                controller: _emailController,
                autofocus: false,
                keyboardType: TextInputType.emailAddress,
                decoration:
                    InputDecorations.buildInputDecoration_1(hint_text: ""),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              LangText(context: context).getLocal().profile_phone,
              style: TextStyle(
                  color: MyTheme.app_accent_color, fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              height: 36,
              child: TextField(
                controller: _phoneController,
                autofocus: false,
                maxLength: 10,
                keyboardType: TextInputType.phone,
                decoration: InputDecorations.buildInputDecoration_1(
                    hintTextColor: MyTheme.light_grey, hint_text: "987XXXXXX"),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              isAddGst = !isAddGst;
              setState(() {});
            },
            child: Row(
              children: [
                Icon(
                  isAddGst ? Icons.check_box : Icons.check_box_outline_blank,
                  color: MyTheme.app_accent_color,
                ),
                SizedBox(
                  width: 10.0,
                ),
                Text("Add Gst")
              ],
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          if (isAddGst) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                "Gst Number",
                style: TextStyle(
                    color: MyTheme.app_accent_color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _gstController,
                  autofocus: false,
                  keyboardType: TextInputType.text,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintTextColor: MyTheme.light_grey,
                      hint_text: "22AAAAA0000A1Z5"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _companyName,
                  autofocus: false,
                  keyboardType: TextInputType.text,
                  decoration: InputDecorations.buildInputDecoration_1(
                    hintTextColor: MyTheme.light_grey,
                    hint_text: "Company name",
                  ),
                ),
              ),
            ),
          ],
          Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: () {
                haveRefferalCode = !haveRefferalCode;
                setState(() {});
              },
              child: Row(
                children: [
                  Icon(haveRefferalCode
                      ? Icons.check_box
                      : Icons.check_box_outline_blank),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text("Have a refferal code?")
                ],
              ),
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          if (haveRefferalCode) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Row(
                children: [
                  Text(
                    "Refferal Code",
                    style: TextStyle(
                        color: MyTheme.app_accent_color,
                        fontWeight: FontWeight.w600),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _referalCodeController,
                  autofocus: false,
                  keyboardType: TextInputType.text,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintTextColor: MyTheme.light_grey, hint_text: ""),
                ),
              ),
            ),
          ],
          Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: () {
                haveCouponCode = !haveCouponCode;
                setState(() {});
              },
              child: Row(
                children: [
                  Icon(haveCouponCode
                      ? Icons.check_box
                      : Icons.check_box_outline_blank),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text("Have a coupon code?")
                ],
              ),
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          if (haveCouponCode) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Row(
                children: [
                  Text(
                    "Coupon Code",
                    style: TextStyle(
                        color: MyTheme.app_accent_color,
                        fontWeight: FontWeight.w600),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: Row(
                  children: [
                    Flexible(
                        child: TextField(
                      controller: _couponcodeController,
                      autofocus: false,
                      keyboardType: TextInputType.text,
                      decoration: InputDecorations.buildInputDecoration_1(
                          hintTextColor: MyTheme.light_grey, hint_text: ""),
                    )),
                    SizedBox(
                      width: 10.0,
                    ),
                    Container(
                      width: 80,
                      height: 36,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: MyTheme.textfield_grey, width: 1),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0))),
                      child: isCouponApiLoading
                          ? Center(
                              child: Container(
                                height: 20.0,
                                width: 20.0,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1.0,
                                ),
                              ),
                            )
                          : !isCouponApplied
                              ? TextButton(
                                  // minWidth: MediaQuery.of(context).size.width,
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8.0))),
                                  ),
                                  //height: 50,
                                  child: Text(
                                    "Apply",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  onPressed: () {
                                    print("Clicked sir......");
                                    if (_couponcodeController.text.isNotEmpty) {
                                      isErrorMessage = false;
                                      applyCouponCode(
                                          argTotalAmount:
                                              totalAmount.toString(),
                                          couponCode:
                                              _couponcodeController.text);
                                    } else {
                                      isErrorMessage = true;
                                      errorMessage = "Please enter coupon code";
                                    }
                                    setState(() {});
                                  },
                                )
                              : TextButton(
                                  // minWidth: MediaQuery.of(context).size.width,
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8.0))),
                                  ),
                                  //height: 50,
                                  child: Text(
                                    "Cancel",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  onPressed: () {
                                    isCouponApplied = false;
                                    totalAmount = getTotalAmount();
                                    isErrorMessage = false;
                                    couponDoscunt = 0.0;
                                    setState(() {});
                                  },
                                ),
                    )
                  ],
                ),
              ),
            ),
            if (isErrorMessage)
              Text(
                errorMessage,
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500),
              ),
            if (isCouponApplied)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  "Coupon Applied",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500),
                ),
              )
          ],
          SizedBox(
            height: 10.0,
          ),
          getGstRow(
              title: "Sub Total", isTitleBold: true, value: "${widget.price}"),
          SizedBox(
            height: 10.0,
          ),
          getGstRow(
              title: "CGST(9%)",
              isTitleBold: false,
              value: (double.parse(totalAmount.toString()) * 0.09)
                  .toStringAsFixed(2)),
          SizedBox(
            height: 10.0,
          ),
          getGstRow(
              title: "SGST(9%)",
              isTitleBold: false,
              value: (double.parse(totalAmount.toString()) * 0.09)
                  .toStringAsFixed(2)),
          SizedBox(
            height: 10.0,
          ),
          if (couponDoscunt > 0) ...[
            getGstRow(
                title: "Coupon Discount",
                isTitleBold: false,
                value: (double.parse(couponDoscunt.toString()))
                    .toStringAsFixed(2)),
            SizedBox(
              height: 10.0,
            )
          ],
          getGstRow(
              title: "Total", isTitleBold: true, value: "Rs ${totalAmount}"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Container(
                  width: 120,
                  height: 36,
                  decoration: BoxDecoration(
                      border:
                          Border.all(color: MyTheme.textfield_grey, width: 1),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(8.0))),
                  child: TextButton(
                    // minWidth: MediaQuery.of(context).size.width,
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0))),
                    ),
                    //height: 50,
                    child: Text(
                      "Make Payment",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                    onPressed: () {
                      // widget.paymentDetailsRequest.gstNumber =
                      //     gstController.text;
                      // widget.paymentDetailsRequest.companyName =
                      //     companyController.text;

                      if (isValidData()) {
                        if (widget.onMakePayment != null) {
                          widget.onMakePayment!(
                            widget.packageId ?? '',
                            totalAmount.toString(),
                            _referalCodeController.text,
                            _gstController.text,
                            _companyName.text,
                            _couponcodeController.text,
                            _phoneController.text
                          );
                        }
                      }
                    },
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Container(
                  width: 120,
                  height: 36,
                  decoration: BoxDecoration(
                      border:
                          Border.all(color: MyTheme.textfield_grey, width: 1),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(8.0))),
                  child: TextButton(
                    // minWidth: MediaQuery.of(context).size.width,
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.red,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0))),
                    ),
                    //height: 50,
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget getGstRow({String? title, String? value, bool isTitleBold = false}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title ?? '',
              style: TextStyle(
                  fontWeight: isTitleBold ? FontWeight.bold : FontWeight.normal,
                  color: MyTheme.app_accent_color),
            ),
            Text(
              value ?? '',
              style: TextStyle(
                  fontWeight: FontWeight.normal, color: MyTheme.grey_153),
            )
          ],
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          height: 0.5,
          color: MyTheme.medium_grey,
        )
      ],
    );
  }

  int getTotalAmount() {
    return (double.parse(widget.price ?? '') +
            ((double.parse(widget.price ?? '') * 0.09) * 2))
        .round();
  }

  bool isValidData() {
    if (_nameController.text.isEmpty) {
      CommonUtils.showRedToast("Please enter shop name", context);
      return false;
    } else if (_emailController.text.isEmpty) {
      CommonUtils.showRedToast("Please enter email", context);
      return false;
    } else if (!CommonUtils.isValidMobile(_phoneController.text.trim())) {
      CommonUtils.showRedToast("Please enter valid phone ", context);
      return false;
    } else if (isAddGst && _gstController.text.isEmpty) {
      CommonUtils.showRedToast("Please enter gst number ", context);
      return false;
    } else if (isAddGst && !checkValidGstNumber(_gstController.text.trim())) {
      CommonUtils.showRedToast("Please enter valid gst number", context);
      return false; // Added return false
    } else if (isAddGst && _companyName.text.isEmpty) {
      CommonUtils.showRedToast("Please enter company name ", context);
      return false;
    } else if (haveRefferalCode && _referalCodeController.text.isEmpty) {
      CommonUtils.showRedToast("Please enter refferal code", context);
      return false;
    } else if (haveCouponCode && _couponcodeController.text.isEmpty) {
      CommonUtils.showRedToast("Please enter coupon code ", context);
      return false;
    } else {
      return true;
    }
  }

  bool isCouponApiLoading = false;

  void applyCouponCode({String? couponCode, String? argTotalAmount}) async {
    isCouponApiLoading = true;
    setState(() {});
    VerifyCouponMaster verifyCouponMaster = await ProductRepository()
        .verufyCouponCode(couponCode: couponCode, totalAmount: argTotalAmount);
    isCouponApiLoading = false;
    setState(() {});
    if (verifyCouponMaster != null) {
      if (verifyCouponMaster.success ?? true) {
        CommonUtils.showGreenToast("Coupon applied successfully!", context);
        totalAmount =
            double.parse(verifyCouponMaster.data?.tAmount ?? '').round();
        couponDoscunt =
            double.parse(verifyCouponMaster.data?.discountAmount ?? '');
        isCouponApplied = true;
      } else {
        couponDoscunt = 0.0;
        isErrorMessage = true;
        errorMessage = verifyCouponMaster.message ?? '';
      }
    } else {
      couponDoscunt = 0.0;
      isErrorMessage = true;
      errorMessage = "Failed to verify coupon. Try again";
    }
    setState(() {});
  }
}
