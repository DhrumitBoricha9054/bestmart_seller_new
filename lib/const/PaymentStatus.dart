import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:flutter/material.dart';

class PaymentStatus {
  String? option_key;
  String? name;

  PaymentStatus(this.option_key, this.name);

  static List<PaymentStatus> getPaymentStatusList(BuildContext context) {
    return <PaymentStatus>[
      PaymentStatus(
          '', LangText(context: context).getLocal().order_list_screen_all),
      PaymentStatus(
          'paid', LangText(context: context).getLocal().order_list_screen_paid),
      PaymentStatus('unpaid',
          LangText(context: context).getLocal().order_list_screen_unpaid),
    ];
  }

  static List<PaymentStatus> getPaymentStatusListForUpdater(
      BuildContext context) {
    return <PaymentStatus>[
      PaymentStatus(
          'paid', LangText(context: context).getLocal().order_list_screen_paid),
      PaymentStatus('unpaid',
          LangText(context: context).getLocal().order_list_screen_unpaid),
    ];
  }
}
