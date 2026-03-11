import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:flutter/material.dart'; // Ensure you import flutter material library

class DeliveryStatus {
  String option_key;
  String name;

  DeliveryStatus(this.option_key, this.name);

  static List<DeliveryStatus> getDeliveryStatusList(BuildContext context) {
    return <DeliveryStatus>[
      DeliveryStatus(
          '', LangText(context: context).getLocal().order_list_screen_all),
      DeliveryStatus('pending',
          LangText(context: context).getLocal().order_list_screen_pending),
      DeliveryStatus('confirmed',
          LangText(context: context).getLocal().order_list_screen_confirmed),
      DeliveryStatus('picked_up',
          LangText(context: context).getLocal().order_list_screen_picked_up),
      DeliveryStatus('on_the_way',
          LangText(context: context).getLocal().order_list_screen_on_the_way),
      DeliveryStatus('delivered',
          LangText(context: context).getLocal().order_list_screen_delivered),
      DeliveryStatus('cancelled',
          LangText(context: context).getLocal().order_list_screen_cancelled),
    ];
  }

  static List<DeliveryStatus> getDeliveryStatusListForUpdate(
      BuildContext context) {
    return <DeliveryStatus>[
      DeliveryStatus('pending',
          LangText(context: context).getLocal().order_list_screen_pending),
      DeliveryStatus('confirmed',
          LangText(context: context).getLocal().order_list_screen_confirmed),
      DeliveryStatus('picked_up',
          LangText(context: context).getLocal().order_list_screen_picked_up),
      DeliveryStatus('on_the_way',
          LangText(context: context).getLocal().order_list_screen_on_the_way),
      DeliveryStatus('delivered',
          LangText(context: context).getLocal().order_list_screen_delivered),
      DeliveryStatus('cancelled',
          LangText(context: context).getLocal().order_list_screen_cancelled),
    ];
  }
}
