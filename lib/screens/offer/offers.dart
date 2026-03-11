import 'package:active_ecommerce_seller_app/custom/device_info.dart';
import 'package:active_ecommerce_seller_app/custom/loading.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/route_transaction.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/data_model/offer_list_response.dart';
import 'package:active_ecommerce_seller_app/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/offer_repository.dart';
import 'package:active_ecommerce_seller_app/screens/offer/edit_offer.dart';
import 'package:active_ecommerce_seller_app/screens/offer/new_offer.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';

class Offers extends StatefulWidget {
  const Offers({Key? key}) : super(key: key);

  @override
  State<Offers> createState() => _OffersState();
}

class _OffersState extends State<Offers> {
  List<Offer> _offers = [];
  Loading _loading = Loading();
  bool _faceData = false;

  getOfferList() async {
    var response = await OfferRepository().getOffers();
    _offers.addAll(response.data ?? []);
    print(_offers.isEmpty);
    _faceData = true;
    setState(() {});
  }

  deleteOffer(String id) async {
    _loading.show();
    var response = await OfferRepository().deleteOffer(id);
    _loading.hide();
    if (response.result ?? false) {
      ToastComponent.showDialog(response.message ?? '',
          backgroundColor: MyTheme.white,
          textStyle: TextStyle(color: MyTheme.black),
          gravity: Toast.center,
          context: context,
          duration: Toast.lengthLong);
      refresh();
    }
  }

  fetchData() {
    getOfferList();
  }

  clearData() {
    _offers = [];
    _faceData = false;
  }

  Future<bool> resetData() async {
    clearData();
    fetchData();
    setState(() {});
    return true;
  }

  Future<void> refresh() async {
    await resetData();
    return Future.delayed(Duration(seconds: 1));
  }

  @override
  void initState() {
    fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
              context: context,
              title: "YouTube Shorts Upload")
          .show(),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  buildAddOfferContainer(context),
                  SizedBox(
                    height: 20,
                  ),
                  _faceData
                      ? _offers.isEmpty
                          ? Center(
                              child: Text(LangText(context: context)
                                  .getLocal()
                                  .common_no_more_Data),
                            )
                          : buildOffersListView()
                      : buildShimmerList(context),
                ],
              )),
        ),
      ),
    );
  }

  Widget buildShimmerList(BuildContext context) {
    return Column(
      children: List.generate(
          8,
          (index) => Container(
              margin: EdgeInsets.only(bottom: 20),
              child: ShimmerHelper().buildBasicShimmer(
                  height: 96, width: DeviceInfo(context).getWidth()))),
    );
  }

  ListView buildOffersListView() {
    return ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: _offers.length,
        itemBuilder: (context, index) {
          return buildOfferItem(index);
        });
  }

  Widget buildOfferItem(int index) {
    return MyWidget.customCardView(
      backgroundColor: MyTheme.white,
      elevation: 5,
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      height: 96,
      width: DeviceInfo(context).getWidth(),
      borderColor: MyTheme.light_grey,
      borderRadius: 10,
      child: Row(
        children: [
          Container(
            width: DeviceInfo(context).getWidth() - 85,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (_offers[index].youtubeShortsLink != null &&
                    _offers[index].youtubeShortsLink!.isNotEmpty)
                  Row(
                    children: [
                      Icon(
                        Icons.play_circle_outline,
                        color: MyTheme.app_accent_color,
                        size: 18,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "YouTube Shorts",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: MyTheme.app_accent_color),
                      ),
                    ],
                  ),
                if (_offers[index].youtubeShortsDescription != null &&
                    _offers[index].youtubeShortsDescription!.isNotEmpty)
                  Text(
                    _offers[index].youtubeShortsDescription ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                      color: MyTheme.grey_153,
                    ),
                  ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: () {
                  MyTransaction(context: context)
                      .push(EditOffer(id: _offers[index].id.toString()))
                      .then((value) => refresh());
                },
                child: MyWidget.customCardView(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  borderRadius: 15,
                  height: 30,
                  width: 30,
                  backgroundColor: MyTheme.app_accent_color,
                  child: Image.asset(
                    'assets/icon/edit.png',
                    width: 10,
                    height: 10,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  showDeleteWarningDialog(_offers[index].id.toString());
                },
                child: MyWidget.customCardView(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  borderRadius: 15,
                  height: 30,
                  width: 30,
                  backgroundColor: MyTheme.app_accent_color,
                  child: Image.asset(
                    'assets/icon/delete.png',
                    width: 10,
                    height: 10,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget buildAddOfferContainer(BuildContext context) {
    return InkWell(
      onTap: () {
        MyTransaction(context: context).push(NewOffer()).then((value) {
          refresh();
        });
      },
      child: MyWidget().myContainer(
          height: 75,
          width: DeviceInfo(context).getWidth(),
          borderRadius: 10,
          bgColor: MyTheme.app_accent_color_extra_light,
          borderColor: MyTheme.app_accent_color,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Upload YouTube Shorts",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: MyTheme.app_accent_color),
              ),
              Image.asset(
                'assets/icon/add.png',
                width: 18,
                height: 18,
                color: MyTheme.app_accent_color,
              )
            ],
          )),
    );
  }

  showDeleteWarningDialog(id) {
    showDialog(
        context: context,
        builder: (context) => Container(
              width: DeviceInfo(context).getWidth() * 1.5,
              child: AlertDialog(
                title: Text(
                  LangText(context: context).getLocal().common_warning,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: MyTheme.red),
                ),
                content: Text(
                  LangText(context: context)
                      .getLocal()
                      .common_delete_warning_text,
                  style: const TextStyle(
                      fontWeight: FontWeight.w400, fontSize: 14),
                ),
                actions: [
                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: MyTheme.app_accent_color,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        LangText(context: context).getLocal().common_no,
                        style: TextStyle(color: MyTheme.white, fontSize: 12),
                      )),
                  TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: MyTheme.app_accent_color,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        deleteOffer(id);
                      },
                      child: Text(
                          LangText(context: context).getLocal().common_yes,
                          style:
                              TextStyle(color: MyTheme.white, fontSize: 12))),
                ],
              ),
            ));
  }
}

