import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_seller_app/const/app_style.dart';
import 'package:active_ecommerce_seller_app/custom/device_info.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/route_transaction.dart';
import 'package:active_ecommerce_seller_app/custom/select_payment_list.dart';
import 'package:active_ecommerce_seller_app/custom/submitButton.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/data_model/message_master.dart';
import 'package:active_ecommerce_seller_app/data_model/payment_type_response.dart';
import 'package:active_ecommerce_seller_app/data_model/seller_package_response.dart';
import 'package:active_ecommerce_seller_app/helpers/common_utils.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_seller_app/helpers/shop_info_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/payment_repository.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';
import 'package:active_ecommerce_seller_app/screens/payment_success_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/bkash_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/iyzico_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/offline_payment_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/paypal_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/paytm_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/razorpay_screen.dart';
import 'package:active_ecommerce_seller_app/screens/payments/stripe_screen.dart';
import 'package:active_ecommerce_seller_app/screens/select_payment_method_screen.dart';
import 'package:active_ecommerce_seller_app/screens/seller_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import '../custom/input_decorations.dart';

class Packages extends StatefulWidget {
  const Packages({Key? key}) : super(key: key);

  @override
  State<Packages> createState() => _PackagesState();
}

class _PackagesState extends State<Packages> {
  List<Package> _packages = [];
  bool _isFetchAllData = false;

  List<PaymentTypeResponse> _onlinePaymentList = [];
  List<PaymentTypeResponse> _offlinePaymentList = [];
  List<PaymentTypeResponse> _rewardPaymentList = [];
  final List<PaymentType> _paymentOptions = PaymentOption.getList();

  PaymentTypeResponse? _selectedOnlinePaymentTypeValue;
  PaymentTypeResponse? _selectedOfflinePaymentTypeValue;
  PaymentTypeResponse? _selectedRewardPaymentTypeValue;
  PaymentType? _selectedPaymentOption;
  int subscribedPackageIndex = -1;
  String amount = "";
  String packageID = "";
  String refferalCode = "";
  String couponCode = "";
  String gstNo = "";
  String companyName = "";
  String phone = "";



  Future<bool> getPackageList() async {
    try {
      SellerPackageResponse response =
          await ShopRepository().getSellerPackageRequest();
      response.data?.forEach((element) {
        _packages.add(element);
      });
      int selectIndex = -1;
      for (int i = 0; i < _packages.length; i++) {
        Package iPackage = _packages[i];
        if (iPackage.id.toString() == sellerPackageId.$.toString()) {
          // subscribedPackageIndex =i;
          print(".....................${iPackage.id.toString()}");
          print(".....................${sellerPackageId.$.toString()}");
          selectIndex = i;
          iPackage.isSubscibed = true;
          print("subscribedPackageIndex $subscribedPackageIndex");
        } else {
          iPackage.isSubscibed = false;
        }
      }
      subscribedPackageIndex = selectIndex;
    } on Exception catch (e) {
      // TODO
      print(e.toString());
    }

    setState(() {});
    return true;
  }

  Future<void> checkOfflineApproval({String? packageId, String? price}) async {
    try {
      Map<String, dynamic> mapParams = Map();
      mapParams['package_id'] = packageId ?? '';
      mapParams['user_id'] = seller_id.$;
      MessageMaster response =
          await ShopRepository().checkOfflineApproval(jsonEncode(mapParams));
      if (response.success != null && (response.success ?? true)) {
        if (double.parse(price ?? '0') <= 0) {
          sendFreePackageReq(packageId ?? '');
          return;
        }
        if (offline_payment_addon.$) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelectPaymentMethodScreen(
                onlinePaymentList: _onlinePaymentList,
                offlinePaymentList: _offlinePaymentList,
                rewardPaymentList: _rewardPaymentList,
                selectedOfflinePaymentTypeValue:
                    _selectedOfflinePaymentTypeValue,
                selectedRewardPaymentTypeValue: _selectedRewardPaymentTypeValue,
                refferalCode: refferalCode,
                couponCode: couponCode,
                gstNo: gstNo,
                companyName: companyName,
                packageID: packageID,
                amount: amount,
                selectedOnlinePaymentTypeValue: _selectedOnlinePaymentTypeValue,
                phone: phone,
              ),
            ),
          );
          // selectPaymentOption(price ?? '', packageId ?? '');
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelectPaymentMethodScreen(
                onlinePaymentList: _onlinePaymentList,
                offlinePaymentList: _offlinePaymentList,
                rewardPaymentList: _rewardPaymentList,
                selectedOfflinePaymentTypeValue:
                    _selectedOfflinePaymentTypeValue,
                selectedRewardPaymentTypeValue: _selectedRewardPaymentTypeValue,
                refferalCode: refferalCode,
                couponCode: couponCode,
                gstNo: gstNo,
                companyName: companyName,
                packageID: packageID,
                amount: amount,
                selectedOnlinePaymentTypeValue: _selectedOnlinePaymentTypeValue,
                phone: phone,
              ),
            ),
          );
          // selectOnlinePaymentType(price ?? '', packageId ?? '');
        }
      } else {
        CommonUtils.showRedToast(response.message ?? '', context);
      }
    } on Exception catch (e) {
      print(e.toString());
    }
    setState(() {});
  }

  Future<bool> getOnlinePaymentList() async {
    var response = await PaymentRepository()
        .getPaymentResponseList(list: "online", mode: "seller_package");

    _onlinePaymentList.addAll(response);

    // if (_onlinePaymentList.isNotEmpty) {
    //   _selectedOnlinePaymentTypeValue = _onlinePaymentList.first;
    // } else {
    //   //print("Online payment List is Empty");
    // }
    setState(() {});
    return true;
  }

  Future<bool> getOfflinePaymentList() async {
    var response = await PaymentRepository()
        .getPaymentResponseList(list: "offline", mode: "seller_package");
    print("Offline Payment ${jsonEncode(response)}");
    _offlinePaymentList.addAll(response);
    if (_offlinePaymentList.isNotEmpty) {
      _selectedOfflinePaymentTypeValue = _offlinePaymentList.first;
    }

    setState(() {});
    return true;
  }

  Future<bool> getRewardPaymentList() async {
    var response = await PaymentRepository()
        .getPaymentResponseList(list: "reward_point", mode: "reward");
    print("Reward Payment ${jsonEncode(response)}");
    _rewardPaymentList.addAll(response);
    if (_rewardPaymentList.isNotEmpty) {
      _selectedRewardPaymentTypeValue = _rewardPaymentList.first;
    }
    setState(() {});
    return true;
  }

  Future<bool> sendFreePackageReq(id) async {
    var response = await ShopRepository().purchaseFreePackageRequest(id);
    ToastComponent.showDialog(response.message ?? '',
        context: context, gravity: Toast.center, duration: Toast.lengthLong);
    if (response.result == true) {
      Navigator.pushAndRemoveUntil(context,
          MaterialPageRoute(
            builder: (context) {
              return TansactionSucssecView();
            },
          ), (route) => false);
    }
    setState(() {});
    return true;
  }

  Future<bool> fetchData() async {
    getOnlinePaymentList();
    if (offline_payment_addon.$) {
      getOfflinePaymentList();
    }
    getRewardPaymentList();
    await getPackageList();

    _isFetchAllData = true;
    return true;
  }

  clearData() {
    _onlinePaymentList = [];
    _isFetchAllData = false;
    _packages = [];
    setState(() {});
  }

  Future<bool> resetData() {
    clearData();
    return fetchData();
  }

  Future<void> refresh() async {
    await resetData();
    return Future.delayed(const Duration(seconds: 0));
  }

  sendPaymentPage({String? package_id, String? payment_method_key, amount}) {
    switch (payment_method_key) {
      case "stripe":
        MyTransaction(context: context)
            .push(StripeScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        break;

      case "iyzico":
        MyTransaction(context: context)
            .push(IyzicoScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        ;
        break;

      case "bkash":
        MyTransaction(context: context)
            .push(BkashScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        ;
        break;

      case "paytm":
        if (seller_phone.$ != null && seller_phone.$.isNotEmpty) {
          MyTransaction(context: context)
              .push(PaytmScreen(
            amount: double.parse(amount.toString()),
            payment_method_key: payment_method_key,
            payment_type: "seller_package_payment",
            sellerPackageId: package_id,
            refferalCode: refferalCode,
            coupon_code: couponCode,
            gstNo: gstNo,
            companyName: companyName,
          ))
              .then((value) async {
            await ShopInfoHelper().setShopInfo();
            _packages.clear();
            getPackageList();
            setState(() {});
          });
          ;
        } else {
          showEnterEmailDialog(
              amount: amount,
              package_id: package_id ?? '',
              payment_method_key: payment_method_key ?? '');
        }
        break;

      case "razorpay":
        MyTransaction(context: context)
            .push(RazorpayScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
          sellerPackageId: package_id,
          refferalCode: refferalCode,
          couponCode: couponCode,
          gstNo: gstNo,
          companyName: companyName,
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });

        break;
      case "paypal_payment":
        MyTransaction(context: context)
            .push(PaypalScreen(
          amount: double.parse(amount.toString()),
          payment_method_key: payment_method_key ?? '',
          payment_type: "seller_package_payment",
        ))
            .then((value) async {
          await ShopInfoHelper().setShopInfo();
          _packages.clear();
          getPackageList();
          setState(() {});
        });
        break;
      default:
        break;
    }
  }

  @override
  void initState() {
    _selectedPaymentOption = _paymentOptions.first;
    fetchData();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
              context: context,
              title: LangText(context: context)
                  .getLocal()
                  .package_upgrade_screen_title)
          .show(),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: AppStyles.layoutMargin, vertical: 10.0),
            child: buildList(),
          ),
        ),
      ),
    );
  }

  Widget buildList() {
    print("_packages.length:-${_packages.length}");
    return _isFetchAllData
        ? ListView.builder(
            itemCount: _packages.length,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return packageItem(
                index,
                context,
                _packages[index].logo ?? '',
                _packages[index].name ?? '',
                _packages[index].amount ?? '',
                _packages[index].duration.toString(),
                _packages[index].productUploadLimit.toString(),
                _packages[index].price,
                _packages[index].id,
              );
            })
        : loadingShimmer();
  }

  Widget loadingShimmer() {
    return ShimmerHelper().buildListShimmer(item_count: 10, item_height: 170.0);
  }

  Widget packageItem(
    int index,
    BuildContext context,
    String url,
    String packageName,
    String packagePrice,
    String packageDate,
    String packageProduct,
    price,
    package_id,
  ) {
    print(url);
    print("subscribed index :: $subscribedPackageIndex");
    return index < subscribedPackageIndex
        ? Container(
            margin: EdgeInsets.only(bottom: 20, top: index == 0 ? 20 : 0),
            foregroundDecoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.7),
                borderRadius: BorderRadius.circular(10.0)),
            child: MyWidget.customCardView(
                elevation: 5,
                borderWidth: 1,
                height: 170.0,
                borderRadius: 6,
                width: DeviceInfo(context).getWidth(),
                borderColor: MyTheme.app_accent_border,
                backgroundColor: MyTheme.app_accent_color_extra_light,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyWidget.imageWithPlaceholder(
                        width: 30.0,
                        height: 30.0,
                        url: url,
                        backgroundColor: MyTheme.noColor),
                    Text(
                      packageName,
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.normal),
                    ),
                    Container(
                      width: DeviceInfo(context).getWidth() / 2,
                      child: SubmitBtn.show(
                          height: 30,
                          width: DeviceInfo(context).getWidth() / 3,
                          onTap: () {
                            if (double.parse(price.toString()) <= 0) {
                              sendFreePackageReq(package_id);
                              print(",............$package_id");
                              print(",............${access_token.$}");
                              return;
                            }
                            if (offline_payment_addon.$) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      SelectPaymentMethodScreen(
                                    onlinePaymentList: _onlinePaymentList,
                                    offlinePaymentList: _offlinePaymentList,
                                    rewardPaymentList: _rewardPaymentList,
                                    selectedOfflinePaymentTypeValue:
                                        _selectedOfflinePaymentTypeValue,
                                    selectedRewardPaymentTypeValue:
                                        _selectedRewardPaymentTypeValue,
                                    refferalCode: refferalCode,
                                    couponCode: couponCode,
                                    gstNo: gstNo,
                                    companyName: companyName,
                                    packageID: packageID,
                                    amount: amount,
                                    selectedOnlinePaymentTypeValue:
                                        _selectedOnlinePaymentTypeValue,
                                    phone: phone,
                                  ),
                                ),
                              );
                              // selectPaymentOption(price, package_id);
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      SelectPaymentMethodScreen(
                                    onlinePaymentList: _onlinePaymentList,
                                    offlinePaymentList: _offlinePaymentList,
                                    rewardPaymentList: _rewardPaymentList,
                                    selectedOfflinePaymentTypeValue:
                                        _selectedOfflinePaymentTypeValue,
                                    selectedRewardPaymentTypeValue:
                                        _selectedRewardPaymentTypeValue,
                                    refferalCode: refferalCode,
                                    couponCode: couponCode,
                                    gstNo: gstNo,
                                    companyName: companyName,
                                    packageID: packageID,
                                    amount: amount,
                                    selectedOnlinePaymentTypeValue:
                                        _selectedOnlinePaymentTypeValue,
                                    phone: phone,
                                  ),
                                ),
                              );
                              // selectOnlinePaymentType(price, package_id);
                            }
                          },
                          backgroundColor: MyTheme.app_accent_color,
                          radius: 3.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                packagePrice,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.white),
                                textAlign: TextAlign.end,
                              ),
                              Text(
                                "/",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.white),
                              ),
                              Text(
                                packageDate +
                                    '' +
                                    LangText(context: context)
                                        .getLocal()
                                        .package_upgrade_screen_days,
                                style: TextStyle(
                                    fontSize: 10, color: MyTheme.light_grey),
                                textAlign: TextAlign.end,
                              ),
                            ],
                          )),
                    ),
                    Container(
                      width: DeviceInfo(context).getWidth() / 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: MyTheme.app_accent_color,
                            size: 11,
                          ),
                          Text(
                            packageProduct +
                                " " +
                                LangText(context: context)
                                    .getLocal()
                                    .package_upgrade_screen_product_upload_limit,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5.0,
                    ),
                    Container(
                      width: DeviceInfo(context).getWidth(),
                      child: Center(
                        child: Text(
                            packagePrice == "Free" ? "Free":
                          "Payable amount (include gst)  Rs ${(double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) + (double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) * 0.18)).toStringAsFixed(2)}",
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
            ),
          )
        : index == subscribedPackageIndex
            ? Container(
                margin: EdgeInsets.only(bottom: 20, top: index == 0 ? 20 : 0),
                foregroundDecoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(10.0)),
                child: MyWidget.customCardView(
                    elevation: 5,
                    margin:
                        EdgeInsets.only(bottom: 20, top: index == 0 ? 20 : 0),
                    padding: EdgeInsets.symmetric(vertical: 15),
                    borderWidth: 1,
                    height: 215.0,
                    borderRadius: 6,
                    width: DeviceInfo(context).getWidth(),
                    borderColor: MyTheme.app_accent_border,
                    backgroundColor: MyTheme.app_accent_color_extra_light,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyWidget.imageWithPlaceholder(
                            width: 30.0,
                            height: 30.0,
                            url: url,
                            backgroundColor: MyTheme.noColor),
                        Text(
                          packageName,
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.normal),
                        ),
                        Container(
                          width: DeviceInfo(context).getWidth() / 2,
                          child: SubmitBtn.show(
                              height: 30,
                              width: DeviceInfo(context).getWidth() / 3,
                              onTap: () {
                                // checkofflineApproval(
                                //     packageId: _packages[index].id.toString(),
                                //     price: _packages[index].price);

                                amount = _packages[index].price.toString();
                                packageID = _packages[index].id.toString();

                                showSellerInfoDialog(
                                    packageId: _packages[index].id.toString(),
                                    price: _packages[index].price);
                              },
                              backgroundColor: MyTheme.app_accent_color,
                              radius: 3.0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    packagePrice,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: MyTheme.white),
                                    textAlign: TextAlign.end,
                                  ),
                                  Text(
                                    "/",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: MyTheme.white),
                                  ),
                                  Text(
                                    packageDate +
                                        '' +
                                        LangText(context: context)
                                            .getLocal()
                                            .package_upgrade_screen_days,
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: MyTheme.light_grey),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              )),
                        ),
                        Container(
                          width: DeviceInfo(context).getWidth() / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: MyTheme.app_accent_color,
                                size: 11,
                              ),
                              Text(
                                packageProduct +
                                    " " +
                                    LangText(context: context)
                                        .getLocal()
                                        .package_upgrade_screen_product_upload_limit,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 5.0,
                        ),
                        Container(
                          width: DeviceInfo(context).getWidth(),
                          child: Center(
                            child: Text(
                              packagePrice == "Free" ? "Free":
                              "Payable amount (include gst)  Rs ${(double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) + (double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) * 0.18)).toStringAsFixed(2)}",
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle_rounded,
                              color: Colors.green,
                              size: 15.0,
                            ),
                            SizedBox(
                              width: 5.0,
                            ),
                            Text(
                              "Subscribed",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: MyTheme.green),
                              textAlign: TextAlign.end,
                            )
                          ],
                        ),
                      ],
                    )),
              )
            : MyWidget.customCardView(
                elevation: 5,
                margin: EdgeInsets.only(bottom: 20, top: index == 0 ? 20 : 0),
                padding: EdgeInsets.symmetric(vertical: 15),
                borderWidth: 1,
                height: 170.0,
                borderRadius: 6,
                width: DeviceInfo(context).getWidth(),
                borderColor: MyTheme.app_accent_border,
                backgroundColor: MyTheme.app_accent_color_extra_light,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyWidget.imageWithPlaceholder(
                        width: 30.0,
                        height: 30.0,
                        url: url,
                        backgroundColor: MyTheme.noColor),
                    Text(
                      packageName,
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.normal),
                    ),
                    Container(
                      width: DeviceInfo(context).getWidth() / 2,
                      child: SubmitBtn.show(
                          height: 30,
                          width: DeviceInfo(context).getWidth() / 3,
                          onTap: () {
                            // checkofflineApproval(
                            //     packageId: _packages[index].id.toString(),
                            //     price: _packages[index].price);

                            amount = _packages[index].price.toString();
                            packageID = _packages[index].id.toString();

                            showSellerInfoDialog(
                                packageId: _packages[index].id.toString(),
                                price: _packages[index].price ?? '');
                          },
                          backgroundColor: MyTheme.app_accent_color,
                          radius: 3.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                packagePrice,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.white),
                                textAlign: TextAlign.end,
                              ),
                              Text(
                                "/",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.white),
                              ),
                              Text(
                                packageDate +
                                    '' +
                                    LangText(context: context)
                                        .getLocal()
                                        .package_upgrade_screen_days,
                                style: TextStyle(
                                    fontSize: 10, color: MyTheme.light_grey),
                                textAlign: TextAlign.end,
                              ),
                            ],
                          )),
                    ),
                    Container(
                      width: DeviceInfo(context).getWidth() / 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: MyTheme.app_accent_color,
                            size: 11,
                          ),
                          Text(
                            packageProduct +
                                " " +
                                LangText(context: context)
                                    .getLocal()
                                    .package_upgrade_screen_product_upload_limit,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5.0,
                    ),
                    // Container(
                    //   width: DeviceInfo(context).getWidth(),
                    //   child: Center(
                    //     child: Text(
                    //       "Payable amount (include gst)  Rs ${(double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) + (double.parse(packagePrice.replaceAll(",", "").replaceAll("Rs", "")) * 0.18)).toStringAsFixed(2)}",
                    //       style: TextStyle(
                    //           fontSize: 12, fontWeight: FontWeight.bold),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              );
  }

  selectOnlinePaymentType(amount, package_id) {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return Container(
              child: AlertDialog(
                title: Text(LangText(context: context)
                    .getLocal()
                    .package_upgrade_screen_payment_type),
                content: DropdownButton<PaymentTypeResponse>(
                  underline: Container(),
                  elevation: 2,
                  isExpanded: true,
                  items: _onlinePaymentList
                      .map<DropdownMenuItem<PaymentTypeResponse>>(
                          (paymentType) => DropdownMenuItem(
                                child: Text(paymentType.name ?? ''),
                                value: paymentType,
                              ))
                      .toList(),
                  value: _selectedOnlinePaymentTypeValue,
                  onChanged: (newValue) {
                    setState(() {
                      _selectedOnlinePaymentTypeValue = newValue;
                    });
                  },
                ),
                actions: [
                  SubmitBtn.show(
                      radius: 5,
                      backgroundColor: MyTheme.red,
                      width: 60,
                      height: 30,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        LangText(context: context).getLocal().common_cancel,
                        style: TextStyle(color: MyTheme.white, fontSize: 12),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 5)),
                  SubmitBtn.show(
                    radius: 5,
                    backgroundColor: MyTheme.green,
                    width: 100,
                    height: 30,
                    onTap: () {
                      Navigator.pop(context);
                      double includeGstAmount = double.parse(
                              amount.replaceAll(",", "").replaceAll("Rs", "")) +
                          (double.parse(amount
                                  .replaceAll(",", "")
                                  .replaceAll("Rs", "")) *
                              0.18);

                      print("Include GST ::::: ${includeGstAmount}");

                      sendPaymentPage(
                          payment_method_key:
                              _selectedOnlinePaymentTypeValue?.payment_type_key,
                          amount: includeGstAmount,
                          package_id: package_id);
                    },
                    child: Center(
                      child: Container(
                        child: Text(
                            LangText(context: context)
                                .getLocal()
                                .common_continue,
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: MyTheme.white, fontSize: 12)),
                      ),
                    ),
                  )
                ],
              ),
            );
          });
        });
  }

  selectOfflinePaymentType(amount, package_id) {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return Container(
              child: AlertDialog(
                title: Text(LangText(context: context)
                    .getLocal()
                    .package_upgrade_screen_payment_type),
                content: DropdownButton<PaymentTypeResponse>(
                  underline: Container(),
                  elevation: 2,
                  isExpanded: true,
                  items: _offlinePaymentList
                      .map<DropdownMenuItem<PaymentTypeResponse>>(
                          (paymentType) => DropdownMenuItem(
                                child: Text(paymentType.name ?? ''),
                                value: paymentType,
                              ))
                      .toList(),
                  value: _selectedOfflinePaymentTypeValue,
                  onChanged: (newValue) {
                    setState(() {
                      _selectedOfflinePaymentTypeValue = newValue;
                    });
                  },
                ),
                actions: [
                  SubmitBtn.show(
                      radius: 5,
                      backgroundColor: MyTheme.red,
                      width: 40,
                      height: 30,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        LangText(context: context).getLocal().common_cancel,
                        style: TextStyle(color: MyTheme.white, fontSize: 12),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 5)),
                  SubmitBtn.show(
                      radius: 5,
                      backgroundColor: MyTheme.green,
                      width: 60,
                      height: 30,
                      onTap: () {
                        Navigator.pop(context);
                        MyTransaction(context: context).push(OfflineScreen(
                          details: _selectedOfflinePaymentTypeValue?.details,
                          refferalCode: refferalCode,
                          gstNo: gstNo,
                          companyName: companyName,
                          couponCode: couponCode,
                          rechargeAmount: double.parse(amount.toString()) +
                              (double.parse(amount.toString()) * 0.18),
                          paymentMethodName:
                              _selectedOfflinePaymentTypeValue?.title,
                          package_id: int.parse(package_id.toString()),
                        ));
                      },
                      child: Text(
                          LangText(context: context).getLocal().common_continue,
                          style: TextStyle(color: MyTheme.white, fontSize: 12)),
                      padding: EdgeInsets.symmetric(horizontal: 5))
                ],
              ),
            );
          });
        });
  }

  selectPaymentOption(amount, package_id) {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return Container(
              child: AlertDialog(
                title: Text(LangText(context: context)
                    .getLocal()
                    .package_upgrade_screen_payment_option),
                content: DropdownButton<PaymentType>(
                  underline: Container(),
                  elevation: 2,
                  isExpanded: true,
                  items: _paymentOptions
                      .map<DropdownMenuItem<PaymentType>>(
                          (paymentType) => DropdownMenuItem(
                                child: Text(paymentType.value),
                                value: paymentType,
                              ))
                      .toList(),
                  value: _selectedPaymentOption,
                  onChanged: (newValue) {
                    setState(() {
                      _selectedPaymentOption = newValue;
                    });
                    Navigator.pop(context);
                    if (_selectedPaymentOption?.key == "online") {
                      selectOnlinePaymentType(amount, package_id);
                    }
                    if (_selectedPaymentOption?.key == "offline") {
                      selectOfflinePaymentType(amount, package_id);
                      // MyTransaction(context: context).push(OfflineScreen());
                    }
                  },
                ),
                actions: [
                  SubmitBtn.show(
                      radius: 5,
                      backgroundColor: MyTheme.red,
                      width: 40,
                      height: 30,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        LangText(context: context).getLocal().common_cancel,
                        style: TextStyle(color: MyTheme.white, fontSize: 12),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 5)),
                ],
              ),
            );
          });
        });
  }

  void showEnterEmailDialog(
      {double? amount, String? payment_method_key, String? package_id}) {
    TextEditingController phoneController = TextEditingController();
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              title: Text("Please enter phone"),
              content: getTextField(
                  controller: phoneController,
                  hint: "Phone",
                  textInputAction: TextInputAction.done),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(color: Colors.red),
                    )),
                TextButton(
                    onPressed: () {
                      if (phoneController.text.isNotEmpty) {
                        Navigator.pop(context);
                        updatePhone(
                            phone: phoneController.text,
                            amount: amount ?? 0.0,
                            payment_method_key: payment_method_key ?? '',
                            package_id: package_id ?? '');
                      }
                    },
                    child: Text(
                      "Continue",
                      style: TextStyle(color: Colors.green),
                    ))
              ],
            );
          });
        });
  }

  Widget getTextField({
    TextEditingController? controller,
    TextInputAction? textInputAction,
    String? hint,
  }) {
    return Container(
      height: 36,
      child: TextField(
        controller: controller,
        textInputAction: textInputAction,
        keyboardType: TextInputType.phone,
        autofocus: false,
        decoration: InputDecorations.buildInputDecoration_1(
            hint_text: hint, fillColor: Colors.grey.shade50),
      ),
    );
  }

  void updatePhone(
      {String? phone,
      double? amount,
      String? payment_method_key,
      String? package_id}) async {
    MessageMaster messageMaster =
        await PaymentRepository().updateProfileEmail(phone: phone ?? '');
    if (messageMaster.success ?? true) {
      seller_phone.$ = phone ?? '';
      seller_phone.save();
      MyTransaction(context: context).push(PaytmScreen(
        amount: double.parse(amount.toString()),
        payment_method_key: payment_method_key,
        payment_type: "seller_package_payment",
        sellerPackageId: package_id,
        refferalCode: refferalCode,
        coupon_code: couponCode,
      ));
    }
  }

  void showSellerInfoDialog({String? packageId, String? price}) {
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 20.0),
            child: SellerInfoView(
              packageId: packageId ?? '',
              price: price ?? '',
              onMakePayment: (String packageId,
                  String price,
                  String refferalCode,
                  String gst,
                  String companyName,
                  String couponCode,
                  String phone) {
                Navigator.pop(context);
                this.refferalCode = refferalCode;
                this.couponCode = couponCode;
                this.phone = phone;
                this.gstNo = gst;
                this.companyName = companyName;
                log("GST :: $gst || $gstNo");
                log("COMPANY :: ${this.companyName} || $companyName");
                log("Amount :::::: $price");
                checkOfflineApproval(
                  packageId: packageId,
                  price: price,
                );
              },
            ),
          );
        });
  }
}
