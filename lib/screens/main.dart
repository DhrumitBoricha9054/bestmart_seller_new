import 'package:active_ecommerce_seller_app/custom/CommonFunctoins.dart';
import 'package:active_ecommerce_seller_app/custom/common_style.dart';
import 'package:active_ecommerce_seller_app/custom/customDateTimes.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/helpers/common_utils.dart';
import 'package:active_ecommerce_seller_app/helpers/shop_info_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/account.dart';
import 'package:active_ecommerce_seller_app/screens/home.dart';
import 'package:active_ecommerce_seller_app/screens/product/products.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:active_ecommerce_seller_app/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:route_transitions/route_transitions.dart';
import '../data_model/inquiry_list_master.dart';
import '../helpers/events.dart';
import '../repositories/notification_repository.dart';
import '../repositories/order_repository.dart';
import 'inquiry_list.dart';
import 'notifiction/notification_screen.dart';

class Main extends StatefulWidget {
  int currentIndex;

  Main({super.key,this.currentIndex = 0});

  @override
  _MainState createState() => _MainState();
}

class _MainState extends State<Main> {
  // int _currentIndex = 0;
  int notificationCount = 0;

  String title = "";
  var _children = [
    Home(fromBottombar: true),
    Products(fromBottomBar: true),
    InquiryListView(fromBottomBar: true),
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void onTapped(int i) {
    if (i == 3) {
      slideRightWidget(newPage: Account(), context: context, opaque: false);
    } else {
      setState(() {
        widget.currentIndex = i;
      });
    }
  }

  void initState() {
    ShopInfoHelper().setShopInfo();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    super.initState();
    getInquiryList();
    eventBus.on<InquiryUnreadCountChangeEvent>().listen((event) {
      print("Event called");
      getInquiryList();
    });
    getNotificatioList();
  }

  void getNotificatioList() async {
    await NotificationsRepository().getUserNotificationList(onFailed: () {
      // Handle error if needed
    }).then((value) {
      if (value != null && value.success != null && value.success!) {
        setState(() {
          notificationCount = value.unReadCount!;
        });
        print("Unread Count => $notificationCount");
      } else {
        // Handle failure if needed
      }
    });
  }

  void getInquiryList() async {
    InquiryListMaster inquiryListMaster =
        await OrderRepository().getInquiryList(startLimit: 1, endLimit: 10);
    CommonUtils.totalUnRead = inquiryListMaster.inquiryUnreadCount;
    setState(() {});
  }

  onPop(value) {}

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (widget.currentIndex != 0) {
          setState(() {
            widget.currentIndex = 0;
          });
          return false;
        } else {
          await CommonFunctions(context).appExitDialog();
          return true;
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: buildAppBar(),
        extendBody: true,
        body: _children[widget.currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          onTap: (int index) async {
            onTapped(index);
            if (index == 0) {
              getNotificatioList();
            }
          },
          currentIndex: widget.currentIndex,
          backgroundColor: Colors.white,
          fixedColor: Theme.of(context).colorScheme.secondary,
          unselectedItemColor: Color.fromRGBO(153, 153, 153, 1),
          items: [
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Image.asset(
                  "assets/icon/dashboard.png",
                  color: widget.currentIndex == 0
                      ? Theme.of(context).colorScheme.secondary
                      : Color.fromRGBO(153, 153, 153, 1),
                  height: 20,
                ),
              ),
              label: LangText(context: context)
                  .getLocal()
                  .dashboard_menu_dashboard,
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Image.asset(
                  "assets/icon/products.png",
                  color: widget.currentIndex == 1
                      ? Theme.of(context).colorScheme.secondary
                      : Color.fromRGBO(153, 153, 153, 1),
                  height: 20,
                ),
              ),
              label:
                  LangText(context: context).getLocal().dashboard_menu_products,
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 40.0,
                width: 40.0,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 10.0),
                      child: Image.asset(
                        "assets/icon/orders.png",
                        color: widget.currentIndex == 2
                            ? Theme.of(context).colorScheme.secondary
                            : Color.fromRGBO(153, 153, 153, 1),
                        height: 20,
                      ),
                    ),
                    if (CommonUtils.totalUnRead > 0)
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          height: 20.0,
                          width: 20.0,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: MyTheme.app_accent_color),
                          child: Text(
                            CommonUtils.totalUnRead.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                  ],
                ),
              ),
              label: LangText(context: context).getLocal().inquiries,
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Image.asset(
                  "assets/icon/account.png",
                  color: widget.currentIndex == 3
                      ? Theme.of(context).colorScheme.secondary
                      : Color.fromRGBO(153, 153, 153, 1),
                  height: 20,
                ),
              ),
              label:
                  LangText(context: context).getLocal().dashboard_menu_account,
            ),
          ],
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      leadingWidth: 0.0,
      backgroundColor: Colors.white,
      elevation: 5,
      centerTitle: false,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          widget.currentIndex == 0
              ? Image.asset(
                  'assets/logo/app_logo_small.png',
                  height: 34,
                  width: 26,
                )
              : Container(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    splashRadius: 15,
                    padding: EdgeInsets.all(0.0),
                    onPressed: () {
                      setState(() {
                        widget.currentIndex = 0;
                      });
                    },
                    icon: Image.asset(
                      'assets/icon/back_arrow.png',
                      height: 20,
                      width: 20,
                      color: MyTheme.app_accent_color,
                    ),
                  ),
                ),
          SizedBox(
            width: 10,
          ),
          Text(
            getTitle(),
            style: MyTextStyle()
                .appbarText()
                .copyWith(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: [
        Visibility(
          visible: widget.currentIndex == 0,
          child: Container(
              alignment: Alignment.center,
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${CustomDateTime.getDate}',
                        style: TextStyle(
                            color: MyTheme.app_accent_color,
                            fontSize: 10,
                            fontWeight: FontWeight.w400),
                      ),
                      Text(
                        '${CustomDateTime.getDayName}',
                        style: TextStyle(
                            color: MyTheme.app_accent_color,
                            fontSize: 10,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  InkWell(
                    onTap: () async {
                      await Navigator.push(context,
                          CupertinoPageRoute(builder: (context) {
                        return NotificationScreen();
                      })).then((_) => getNotificatioList());
                    },
                    child: Container(
                      height: 35.0,
                      width: 30.0,
                      child: Stack(children: [
                        Align(
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.notifications_none,
                            color: MyTheme.grey_153,
                            size: 25.0,
                          ),
                        ),
                        if (notificationCount != null && notificationCount > 0)
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              padding: EdgeInsets.all(4.0),
                              decoration: BoxDecoration(
                                  color: MyTheme.app_accent_color,
                                  shape: BoxShape.circle),
                              child: Text(
                                notificationCount.toString(),
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8.0,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                      ]),
                    ),
                  )
                ],
              )),
        ),
        SizedBox(
          width: 20,
        ),
      ],
    );
  }

  String getTitle() {
    switch (widget.currentIndex) {
      case 0:
        title = LangText(context: context).getLocal().drawer_dashboard;
        break;
      case 1:
        title = LangText(context: context).getLocal().product_screen_products;
        break;
      case 2:
        title = LangText(context: context).getLocal().inquiries;
        break;
      case 3:
        title = LangText(context: context).getLocal().drawer_profile;
        break;
    }
    return title;
  }
}

// class _MainState extends State<Main> {
//   int _currentIndex = 0;
//   int notificationCount = 0;
//
//   String title = "";
//   var _children = [
//     //Text("home"),
//     Home(
//       fromBottombar: true,
//     ),
//     Products(
//       fromBottomBar: true,
//     ),
//     InquiryListView(fromBottomBar: true),
//   ];
//
//   final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
//
//   void onTapped(int i) {
//     if (i == 3) {
//       // setState(() {
//       //   _scaffoldKey.currentState.openEndDrawer();
//       // });
//       //
//       slideRightWidget(newPage: Account(), context: context, opaque: false);
//     } else {
//       setState(() {
//         _currentIndex = i;
//       });
//     }
//   }
//
//   void initState() {
//     ShopInfoHelper().setShopInfo();
//     //re appear statusbar in case it was not there in the previous page
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
//         overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
//     super.initState();
//     getInquiryList();
//     eventBus.on<InquiryUnreadCountChangeEvent>().listen((event) {
//       print("Event called");
//       getInquiryList();
//     });
//     getNotificatioList();
//   }
//
//   void getNotificatioList() async {
//     await NotificationsRepository().getUserNotificationList(onFailed: () {
//       // showRedToast("Oops something went wrong", context);
//     }).then((value) {
//       if (value != null && value.success != null && value.success!) {
//         notificationCount = value.unReadCount!;
//         print("Unread Count => ${notificationCount}");
//       } else {
//         //  showRedToast("Failed to get notification", context);
//       }
//       //setState(() {});
//     });
//   }
//
//   void getInquiryList() async {
//     InquiryListMaster inquiryListMaster =
//         await OrderRepository().getInquiryList(startLimit: 1, endLimit: 10);
//     CommonUtils.totalUnRead = inquiryListMaster.inquiryUnreadCount;
//     setState(() {});
//   }
//
//   onPop(value) {}
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         if (_currentIndex != 0) {
//           setState(() {
//             _currentIndex = 0;
//           });
//           return false; // Do not exit the app
//         } else {
//           await CommonFunctions(context).appExitDialog();
//           return true; // Allow the back button to close the app
//         }
//       },
//       child: Scaffold(
//         key: _scaffoldKey,
//         appBar: buildAppBar(),
//         extendBody: true,
//         body: _children[_currentIndex],
//         bottomNavigationBar: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           onTap: onTapped,
//           currentIndex: _currentIndex,
//           backgroundColor: Colors.white,
//           fixedColor: Theme.of(context).colorScheme.secondary,
//           //Theme.of(context).accentColor,
//           unselectedItemColor: Color.fromRGBO(153, 153, 153, 1),
//           items: [
//             BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: Image.asset(
//                   "assets/icon/dashboard.png",
//                   color: _currentIndex == 0
//                       ? Theme.of(context).colorScheme.secondary
//                       : Color.fromRGBO(153, 153, 153, 1),
//                   height: 20,
//                 ),
//               ),
//               label: LangText(context: context)
//                   .getLocal()
//                   .dashboard_menu_dashboard,
//             ),
//             BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: Image.asset(
//                   "assets/icon/products.png",
//                   color: _currentIndex == 1
//                       ? Theme.of(context).colorScheme.secondary
//                       : Color.fromRGBO(153, 153, 153, 1),
//                   height: 20,
//                 ),
//               ),
//               label:
//                   LangText(context: context).getLocal().dashboard_menu_products,
//             ),
//             BottomNavigationBarItem(
//               icon: Container(
//                 height: 40.0,
//                 width: 40.0,
//                 child: Stack(
//                   alignment: Alignment.topCenter,
//                   children: [
//                     Container(
//                       margin: EdgeInsets.only(top: 10.0),
//                       child: Image.asset(
//                         "assets/icon/orders.png",
//                         color: _currentIndex == 2
//                             ? Theme.of(context).colorScheme.secondary
//                             : Color.fromRGBO(153, 153, 153, 1),
//                         height: 20,
//                       ),
//                     ),
//                     if (CommonUtils.totalUnRead > 0)
//                       Align(
//                         alignment: Alignment.topRight,
//                         child: Container(
//                           height: 20.0,
//                           width: 20.0,
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: MyTheme.app_accent_color),
//                           child: Text(
//                             CommonUtils.totalUnRead.toString(),
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       )
//                   ],
//                 ),
//               ),
//               label: LangText(context: context).getLocal().inquiries,
//             ),
//             BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: Image.asset(
//                   "assets/icon/account.png",
//                   color: _currentIndex == 3
//                       ? Theme.of(context).colorScheme.secondary
//                       : Color.fromRGBO(153, 153, 153, 1),
//                   height: 20,
//                 ),
//               ),
//               label:
//                   LangText(context: context).getLocal().dashboard_menu_account,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   AppBar buildAppBar() {
//     return AppBar(
//       leadingWidth: 0.0,
//       backgroundColor: Colors.white,
//       elevation: 5,
//       centerTitle: false,
//       title: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           _currentIndex == 0
//               ? Image.asset(
//                   'assets/logo/app_logo_small.png',
//                   height: 34,
//                   width: 26,
//                   //color: MyTheme.dark_grey,
//                 )
//               : Container(
//                   width: 24,
//                   height: 24,
//                   child: IconButton(
//                     splashRadius: 15,
//                     padding: EdgeInsets.all(0.0),
//                     onPressed: () {
//                       setState(() {
//                         _currentIndex = 0;
//                       });
//                     },
//                     icon: Image.asset(
//                       'assets/icon/back_arrow.png',
//                       height: 20,
//                       width: 20,
//                       color: MyTheme.app_accent_color,
//                     ),
//                   ),
//                 ),
//           SizedBox(
//             width: 10,
//           ),
//           Text(
//             getTitle(),
//             style: MyTextStyle()
//                 .appbarText()
//                 .copyWith(fontSize: 17, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//       actions: [
//         Visibility(
//           visible: _currentIndex == 0,
//           child: Container(
//               alignment: Alignment.center,
//               child: Row(
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         '${CustomDateTime.getDate}',
//                         style: TextStyle(
//                             color: MyTheme.app_accent_color,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w400),
//                       ),
//                       Text(
//                         '${CustomDateTime.getDayName}',
//                         style: TextStyle(
//                             color: MyTheme.app_accent_color,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w400),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     width: 20,
//                   ),
//                   InkWell(
//                     onTap: () async {
//                       await Navigator.push(context,
//                           CupertinoPageRoute(builder: (context) {
//                         return NotificationScreen();
//                       })).then((_) => getNotificatioList());
//                     },
//                     child: Container(
//                       height: 35.0,
//                       width: 30.0,
//                       child: Stack(children: [
//                         Align(
//                           alignment: Alignment.center,
//                           child: Icon(
//                             Icons.notifications_none,
//                             color: MyTheme.grey_153,
//                             size: 25.0,
//                           ),
//                         ),
//                         if (notificationCount != null && notificationCount > 0)
//                           Align(
//                             alignment: Alignment.topRight,
//                             child: Container(
//                               padding: EdgeInsets.all(4.0),
//                               decoration: BoxDecoration(
//                                   color: MyTheme.app_accent_color,
//                                   shape: BoxShape.circle),
//                               child: Text(
//                                 notificationCount.toString(),
//                                 style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 8.0,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                           )
//                       ]),
//                     ),
//                   )
//                 ],
//               )),
//         ),
//         SizedBox(
//           width: 20,
//         ),
//       ],
//     );
//   }
//
//   String getTitle() {
//     switch (_currentIndex) {
//       case 0:
//         title = AppLocalizations.of(context)!.drawer_dashboard;
//         break;
//       case 1:
//         title = AppLocalizations.of(context)!.product_screen_products;
//         break;
//       case 2:
//         title = AppLocalizations.of(context)!.inquiries;
//         break;
//       case 3:
//         title = AppLocalizations.of(context)!.drawer_profile;
//         break;
//     }
//     return title;
//   }
// }
