import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/route_transaction.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/shop_address.dart';
import 'package:active_ecommerce_seller_app/screens/offer/new_offer.dart';
import 'package:active_ecommerce_seller_app/screens/shop_settings/shop_banner_settings.dart';
import 'package:active_ecommerce_seller_app/screens/shop_settings/shop_delivery_boy_pickup_point_setting.dart';
import 'package:active_ecommerce_seller_app/screens/shop_settings/shop_general_setting.dart';
import 'package:active_ecommerce_seller_app/screens/shop_settings/shop_social_media_setting.dart';
import 'package:active_ecommerce_seller_app/screens/shop_settings/shop_time_view.dart';
import 'package:flutter/material.dart';

class ShopSettings extends StatefulWidget {
  const ShopSettings({super.key});

  @override
  _ShopSettingsState createState() => _ShopSettingsState();
}

class _ShopSettingsState extends State<ShopSettings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
              title: LangText(context: context).getLocal().drawer_shop_Settings,
              context: context)
          .show(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: MyTheme.app_accent_color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    MyTransaction(context: context)
                        .push(const ShopGeneralSetting());
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0, left: 4),
                        child: Image.asset(
                          "assets/icon/general_setting.png",
                          height: 17,
                          width: 17,
                        ),
                      ),
                      Text(
                        LangText(context: context)
                            .getLocal()
                            .shop_setting_screen_general_setting,
                        style: TextStyle(
                            fontSize: 14,
                            color: MyTheme.white,
                            fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.navigate_next_rounded,
                        size: 20,
                        color: MyTheme.white,
                      )
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: delivery_boy_addon.$,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 75,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: MyTheme.app_accent_color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          MyTransaction(context: context)
                              .push(const ShopDeliveryBoyPickupPoint());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(right: 8.0, left: 4),
                              child: Image.asset(
                                "assets/icon/delivery_boy_setting.png",
                                height: 17,
                                width: 17,
                              ),
                            ),
                            Text(
                              LangText(context: context)
                                  .getLocal()
                                  .shop_setting_screen_delivery_boy_pickup_point,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: MyTheme.white,
                                  fontWeight: FontWeight.bold),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.navigate_next_rounded,
                              size: 20,
                              color: MyTheme.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    // minWidth: DeviceInfo(context).getWidth(),
                    onPressed: () {
                      MyTransaction(context: context)
                          .push(const ShopBannerSettings());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0, left: 4),
                          child: Image.asset(
                            "assets/icon/banner_setting.png",
                            height: 17,
                            width: 17,
                          ),
                        ),
                        Text(
                          LangText(context: context)
                              .getLocal()
                              .shop_setting_screen_banner_settings,
                          style: TextStyle(
                              fontSize: 14,
                              color: MyTheme.white,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.navigate_next_rounded,
                          size: 20,
                          color: MyTheme.white,
                        )
                      ],
                    )),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    // minWidth: DeviceInfo(context).getWidth(),
                    onPressed: () {
                      MyTransaction(context: context)
                          .push(const ShopSocialMedialSetting());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0, left: 4),
                          child: Image.asset(
                            "assets/icon/social_setting.png",
                            height: 17,
                            width: 17,
                          ),
                        ),
                        Text(
                          LangText(context: context)
                              .getLocal()
                              .shop_setting_screen_social_media_link,
                          style: TextStyle(
                              fontSize: 14,
                              color: MyTheme.white,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.navigate_next_rounded,
                          size: 20,
                          color: MyTheme.white,
                        )
                      ],
                    )),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      MyTransaction(context: context)
                          .push(const ShopTimeView());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 6.0, left: 0),
                          child: Image.asset(
                            "assets/icon/shop_timing.png",
                            height: 26,
                            width: 26,
                          ),
                        ),
                        Text(
                          "Shop Time",
                          style: TextStyle(
                              fontSize: 14,
                              color: MyTheme.white,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.navigate_next_rounded,
                          size: 20,
                          color: MyTheme.white,
                        )
                      ],
                    )),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      MyTransaction(context: context)
                          .push(const ShopAddress());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 6.0, left: 0),
                          child: Image.asset(
                            "assets/icon/shop_address.png",
                            height: 26,
                            width: 26,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Shop Address",
                          style: TextStyle(
                              fontSize: 14,
                              color: MyTheme.white,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.navigate_next_rounded,
                          size: 20,
                          color: MyTheme.white,
                        )
                      ],
                    )),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 75,
                child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: MyTheme.app_accent_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      MyTransaction(context: context)
                          .push(NewOffer());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 6.0, left: 0),
                          child: Icon(
                            Icons.play_circle_outline,
                            size: 26,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Offer Zone / Shorts Upload",
                          style: TextStyle(
                              fontSize: 14,
                              color: MyTheme.white,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.navigate_next_rounded,
                          size: 20,
                          color: MyTheme.white,
                        )
                      ],
                    )),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
