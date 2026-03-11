import 'dart:math';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/data_model/inquiry_list_master.dart';
import 'package:active_ecommerce_seller_app/helpers/common_utils.dart';
import 'package:active_ecommerce_seller_app/helpers/events.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/order_repository.dart';
import 'package:active_ecommerce_seller_app/screens/chat_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../ui_elements/round_image_view.dart';

class InquiryListView extends StatefulWidget {
  final bool fromBottomBar;

  const InquiryListView({Key? key, this.fromBottomBar = false})
      : super(key: key);

  @override
  _InquiryListViewState createState() => _InquiryListViewState();
}

class _InquiryListViewState extends State<InquiryListView> {
  List<InquiryDetails> inquiryList = [];
  bool isApiLoading = false;
  bool isLoadMore = false;
  int page = 0;
  int totalIsUnread = 0;
  int totalInquiryCount = 0;

  @override
  void initState() {
    super.initState();
    getInquiryList();
  }

  void loadMore() async {
    //inquiryList.add(null);
    isLoadMore = true;
    setState(() {});
    getInquiryList();
  }

  void getInquiryList() async {
    if (inquiryList.length == 0) {
      isApiLoading = true;
      setState(() {});
    }
    InquiryListMaster inquiryListMaster = await OrderRepository()
        .getInquiryList(
            startLimit: inquiryList.length == 0 ? 1 : inquiryList.length,
            endLimit: inquiryList.length == 0 ? 10 : inquiryList.length + 9);

    isLoadMore = false;
    isApiLoading = false;
    if (inquiryList.length > 0) {
      inquiryList.removeLast();
    }
    if (inquiryListMaster != null && (inquiryListMaster.data?.length ?? 0) > 0) {
      totalInquiryCount = inquiryListMaster.totalInquiryCount ?? 0;
      inquiryList.addAll(inquiryListMaster.data ?? []);
      print("Inquiry count..............................$totalInquiryCount");
      inquiryList.forEach((element) {
        if (element.isRead == 0) {
          totalIsUnread = totalIsUnread + 1;
        }
      });
      CommonUtils.totalUnRead = totalIsUnread;
    } else {
      CommonUtils.totalUnRead = 0;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Widget inquiryListView =
    // ListView.builder(
    //     itemCount: inquiryList.length,
    //     shrinkWrap: true,
    //     physics: ClampingScrollPhysics(),
    //     itemBuilder: (context, index) {
    //       if (inquiryList[index] == null) {
    //         return CommonUtils.getBottomProgress(context);
    //       } else if (inquiryList[index].productInfo?.productName != null &&
    //           inquiryList[index].productInfo!.productName!.isNotEmpty) {
    //         return getInquiryItem(inquiryDetails: inquiryList[index]);
    //       } else {
    //         return getSubCategoryInquiryItem(
    //             inquiryDetails: inquiryList[index]);
    //       }
    //     });

    ListView.builder(
        itemCount: inquiryList.length,
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          // Reverse the list before accessing it
          final reversedInquiryList = inquiryList.reversed.toList();
          if (reversedInquiryList[index] == null) {
            return CommonUtils.getBottomProgress(context);
          } else if (reversedInquiryList[index].productInfo?.productName != null &&
              reversedInquiryList[index].productInfo!.productName!.isNotEmpty) {
            return getInquiryItem(inquiryDetails: reversedInquiryList[index]);
          } else {
            return getSubCategoryInquiryItem(
                inquiryDetails: reversedInquiryList[index]);
          }
        }
    );

    final notificationListener = (inquiryList != null && inquiryList.length > 0)
        ? NotificationListener<ScrollNotification>(
            child: inquiryListView,
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                  scrollInfo.metrics.maxScrollExtent) {
                if (!isApiLoading &&
                    !isLoadMore &&
                    inquiryList.length < totalInquiryCount) {
                  print(
                      "Inquiry List Count  ${inquiryList.length}  < ${totalInquiryCount}");
                  loadMore();
                }
              }
              return true; // Or false, depending on whether you want the notification to continue to be dispatched to other listeners
            },
          )
        : Center(
            child: Text(LangText(context: context).getLocal().noInquiriesFound),
          );

    // final notificationListener = (inquiryList != null && inquiryList.length > 0)
    //     ? NotificationListener<ScrollNotification>(
    //         child: inquiryListView,
    //         onNotification: (ScrollNotification scrollInfo) {
    //           if (scrollInfo.metrics.pixels ==
    //               scrollInfo.metrics.maxScrollExtent) {
    //             if (!isApiLoading &&
    //                 !isLoadMore &&
    //                 inquiryList.length < totalInquiryCount) {
    //               print(
    //                   "Inquiry List Count  ${inquiryList.length}  < ${totalInquiryCount}");
    //               loadMore();
    //             }
    //           }
    //         },
    //       )
    //     : Center(
    //         child: Text(LangText(context: context).getLocal().noInquiriesFound),
    //       );

    return Container(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        buildTopSection(context),
        SizedBox(
          height: 10.0,
        ),
        isApiLoading
            ? Container(
                height: MediaQuery.of(context).size.height * 0.8,
                child: Center(
                  child: CircularProgressIndicator(
                    color: MyTheme.app_accent_color,
                    strokeWidth: 1,
                  ),
                ),
              )
            : Flexible(child: notificationListener)
      ],
    ));
  }

  Column buildTopSection(BuildContext context) {
    return Column(
      children: [
        buildAppBar(context),
      ],
    );
  }

  Visibility buildAppBar(BuildContext context) {
    return Visibility(
        visible: !widget.fromBottomBar,
        child: SizedBox(
          height: AppBar().preferredSize.height + 20,
          child: MyAppBar(
                  context: context,
                  title: LangText(context: context).getLocal().inquiries)
              .show(),
        ));
  }

  Widget getInquiryItem({InquiryDetails? inquiryDetails}) {
    return Container(
      constraints: BoxConstraints(minHeight: 100.0),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      padding: EdgeInsets.all(10.0),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: inquiryDetails?.isRead == 0 ? Colors.grey[200] : Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                spreadRadius: 1.0,
                blurRadius: 1.0,
                offset: Offset.zero)
          ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
            child: RoundImage(
              imageUrl: "${inquiryDetails?.customerInfo?.image}",
              height: 50.0,
              width: 50.0,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(
            width: 10.0,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      fit: FlexFit.tight,
                      child: Text(
                        "${inquiryDetails?.customerInfo?.name}",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 18.0),
                      ),
                    ),
                    Spacer(),
                    Flexible(
                      fit: FlexFit.tight,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          // DateFormat("dd MMM yy").format(DateTime.parse(
                          //     inquiryDetails?.inquiryDate ?? '')),
                            inquiryDetails?.inquiryDate ?? '',
                          style: TextStyle(
                              color: Colors.black.withOpacity(0.5),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5.0,
                ),
                Text(
                  // "${inquiryDetails.customerInfo.address}  (${calculateDistance(inquiryDetails.customerInfo.lat, inquiryDetails.customerInfo.long, shop_lat.$, shop_long.$)})",
                  "${inquiryDetails?.customerInfo?.address}  (${double.parse(inquiryDetails?.distance ?? '').toStringAsFixed(2)} Km)",
                  maxLines: 2,
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.7),
                    fontWeight: FontWeight.normal,
                    fontSize: 14.0,
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  children: [
                    Text(
                      LangText(context: context).getLocal().inquiryFor,
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.underline,
                          fontSize: 12.0),
                    ),
                    Text(
                      inquiryDetails?.productInfo?.subCategory?.isNotEmpty ??
                              true
                          ? ": ${inquiryDetails?.productInfo?.subCategory}"
                          : "",
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.underline,
                          fontSize: 12.0),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                if (inquiryDetails?.productInfo != null)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RoundImage(
                        imageUrl:
                            "${inquiryDetails?.productInfo?.productImage}",
                        height: 40.0,
                        width: 40.0,
                        fit: BoxFit.cover,
                        radius: 5.0,
                      ),
                      SizedBox(
                        width: 8.0,
                      ),
                      Flexible(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${inquiryDetails?.productInfo?.productName}",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 14.0,
                            ),
                          ),
                          SizedBox(height: 5.0),
                          Text(
                            "Rs ${inquiryDetails?.productInfo?.productPrice}",
                            style: TextStyle(
                              color: Colors.black.withOpacity(0.8),
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                            ),
                          )
                        ],
                      ))
                    ],
                  ),
                if (inquiryDetails?.subCategoryInfo != null)
                  Text(
                    "${inquiryDetails?.subCategoryInfo?.subCategoryName}",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.0,
                    ),
                  ),
                SizedBox(height: 10.0),
                InkWell(
                  onTap: () {
                    if (inquiryDetails?.customerInfo?.mobile != null &&
                        inquiryDetails!.customerInfo!.mobile!.isNotEmpty) {
                      updateInquiryIsRead(inquiryDetails);
                      CommonUtils.openUrl(
                          'tel:+${inquiryDetails.customerInfo?.mobile}');
                    } else {
                      CommonUtils.showRedToast(
                          LangText(context: context)
                              .getLocal()
                              .phoneNumberNotFound,
                          context);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.call,
                        color: MyTheme.app_accent_color,
                        size: 15,
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        LangText(context: context).getLocal().call,
                        maxLines: 2,
                        style: TextStyle(
                            color: MyTheme.app_accent_color,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.0),
                      ),
                      SizedBox(width: 10.0),
                      if (inquiryDetails?.customerInfo?.userId != "0" &&
                          inquiryDetails!.customerInfo!.userId!.isNotEmpty)
                        InkWell(
                          onTap: () {
                            updateInquiryIsRead(inquiryDetails);
                            Navigator.push(context,
                                CupertinoPageRoute(builder: (context) {
                              return ChatView(
                                peerId:
                                    inquiryDetails.customerInfo?.userId ?? "",
                                peerName:
                                    inquiryDetails.customerInfo?.name ?? "",
                                peerAvatar:
                                    inquiryDetails.customerInfo?.image ?? "",
                              );
                            }));
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.chat,
                                color: MyTheme.app_accent_color,
                                size: 15,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                LangText(context: context).getLocal().chat,
                                maxLines: 1,
                                style: TextStyle(
                                  color: MyTheme.app_accent_color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getSubCategoryInquiryItem({InquiryDetails? inquiryDetails}) {
    return Container(
      constraints: BoxConstraints(minHeight: 100.0),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      padding: EdgeInsets.all(10.0),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: inquiryDetails?.isRead == 0 ? Colors.grey[200] : Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                spreadRadius: 1.0,
                blurRadius: 1.0,
                offset: Offset.zero)
          ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
            child: RoundImage(
              imageUrl: "${inquiryDetails?.customerInfo?.image}",
              height: 50.0,
              width: 50.0,
              fit: BoxFit.cover,
              radius: 0.0,
            ),
          ),
          SizedBox(
            width: 10.0,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      fit: FlexFit.tight,
                      child: Text(
                        "${inquiryDetails?.customerInfo?.name}",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 18.0),
                      ),
                    ),
                    Spacer(),
                    Flexible(
                      fit: FlexFit.tight,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          // DateFormat("dd MMM yy").format(DateTime.parse(
                          //     inquiryDetails?.inquiryDate ?? '')),
                          inquiryDetails?.inquiryDate ?? '',
                          style: TextStyle(
                              color: Colors.black.withOpacity(0.5),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5.0,
                ),
                Text(
                  "${inquiryDetails?.customerInfo?.address}  (${double.parse(inquiryDetails?.distance ?? '').toStringAsFixed(2)} Km)",
                  maxLines: 2,
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.7),
                    fontWeight: FontWeight.normal,
                    fontSize: 14.0,
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  children: [
                    Text(
                      LangText(context: context).getLocal().inquiryFor,
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.underline,
                          fontSize: 12.0),
                    ),
                    Text(
                      inquiryDetails?.productInfo?.subCategory?.isNotEmpty ??
                              true
                          ? ": ${inquiryDetails?.productInfo?.subCategory}"
                          : "",
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.underline,
                          fontSize: 12.0),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                if (inquiryDetails?.productInfo != null)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 8.0,
                      ),
                      Flexible(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${inquiryDetails?.subCategoryInfo?.subCategoryName}",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 14.0,
                            ),
                          ),
                          SizedBox(height: 5.0),
                        ],
                      ))
                    ],
                  ),
                SizedBox(height: 10.0),
                InkWell(
                  onTap: () {
                    if (inquiryDetails?.customerInfo?.mobile != null &&
                        inquiryDetails!.customerInfo!.mobile!.isNotEmpty) {
                      updateInquiryIsRead(inquiryDetails);
                      CommonUtils.openUrl(
                          'tel:+${inquiryDetails.customerInfo?.mobile}');
                    } else {
                      CommonUtils.showRedToast(
                          LangText(context: context)
                              .getLocal()
                              .phoneNumberNotFound,
                          context);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.call,
                        color: MyTheme.app_accent_color,
                        size: 15,
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        LangText(context: context).getLocal().call,
                        maxLines: 2,
                        style: TextStyle(
                            color: MyTheme.app_accent_color,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.0),
                      ),
                      SizedBox(width: 10.0),
                      if (inquiryDetails?.customerInfo?.userId != "0" &&
                          inquiryDetails!.customerInfo!.userId!.isNotEmpty)
                        InkWell(
                          onTap: () {
                            updateInquiryIsRead(inquiryDetails);
                            Navigator.push(context,
                                CupertinoPageRoute(builder: (context) {
                              return ChatView(
                                peerId: inquiryDetails.customerInfo?.userId,
                                peerName: inquiryDetails.customerInfo?.name,
                                peerAvatar: inquiryDetails.customerInfo?.image,
                              );
                            }));
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.chat,
                                color: MyTheme.app_accent_color,
                                size: 15,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                LangText(context: context).getLocal().chat,
                                maxLines: 1,
                                style: TextStyle(
                                  color: MyTheme.app_accent_color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  void updateInquiryIsRead(InquiryDetails inquiryDetails) async {
    if (inquiryDetails.isRead == 0) {
      await OrderRepository()
          .updateInquiryIsRead(inquiryDetails.inquiryId.toString())
          .then((value) {
        eventBus.fire(InquiryUnreadCountChangeEvent());
      });
      inquiryDetails.isRead = 1;
    }
  }

  String calculateDistance(lat1, lon1, lat2, lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
    double distance = 12742 * asin(sqrt(a));
    if (distance < 1) {
      return "${(distance * 1000).toStringAsFixed(0)} m";
    } else {
      return "${(distance * 1000).toStringAsFixed(1)} Km";
    }
  }
}
