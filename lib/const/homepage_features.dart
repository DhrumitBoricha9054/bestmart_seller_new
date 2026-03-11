import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/route_transaction.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/chat_user_list.dart';
import 'package:active_ecommerce_seller_app/screens/money_withdraw.dart';
import 'package:active_ecommerce_seller_app/screens/payment_history.dart';
import 'package:active_ecommerce_seller_app/screens/refund_request.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../helpers/firebase_constant.dart';
import '../providers/chat_provider.dart';

class FeaturesList {
  BuildContext context;

  FeaturesList(this.context);

  List<Widget> getFeatureList() {
    List<Widget> featureList = [];
    featureList.add(
      Visibility(
        visible: conversation_activation.$,
        child: InkWell(
          onTap: () {
            MyTransaction(context: context).push(ChatUserList());
          },
          child: StreamBuilder(
            stream: ChatProvider().getMessageCount(),
            builder: (context, AsyncSnapshot<QuerySnapshot> asyncSnapshot) {
              int newMessageCount = 0;
              if (asyncSnapshot.hasData) {
                var docList =
                    asyncSnapshot.data?.docs ?? []; // Use null-aware operator
                docList.forEach((element) {
                  Map mapElement = element.data() as Map;
                  if (mapElement.containsKey(
                      FirestoreConstants.newMessagesCountFromUser)) {
                    if (int.parse(mapElement[
                                FirestoreConstants.newMessagesCountFromUser]
                            .toString()) >
                        0) {
                      newMessageCount = newMessageCount + 1;
                    }
                  }
                });
              }

              return Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset(
                        'assets/icon/chat.png',
                        width: 16,
                        height: 16,
                        color: MyTheme.white,
                      ),
                      SizedBox(height: 5),
                      Text(
                        LangText(context: context)
                            .getLocal()
                            .dashboard_messages,
                        style: TextStyle(
                          fontSize: 12,
                          color: MyTheme.white,
                        ),
                      ),
                    ],
                  ),
                  if (newMessageCount > 0)
                    Positioned(
                      top: 0,
                      right: -5,
                      child: Container(
                        padding: EdgeInsets.all(4.0),
                        margin: EdgeInsets.only(right: 15.0, top: 5.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          newMessageCount.toString(),
                          style: TextStyle(
                            fontSize: 10.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
    featureList.add(
      Visibility(
        visible: refund_addon.$,
        child: InkWell(
            onTap: () {
              //MyTransaction(context: context).push(RefundRequest());
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => RefundRequest()));
            },
            child: Container(
              // height: 40,
              child: Column(
                children: [
                  Image.asset(
                    'assets/icon/refund.png',
                    width: 16,
                    height: 16,
                    color: MyTheme.white,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    LangText(context: context)
                        .getLocal()
                        .dashboard_refund_requests,
                    style: TextStyle(
                      fontSize: 12,
                      color: MyTheme.white,
                    ),
                  ),
                ],
              ),
            )),
      ),
    );

    featureList.add(
      InkWell(
          onTap: () {
            MyTransaction(context: context).push(MoneyWithdraw());
          },
          child: Container(
            // height: 40,
            child: Column(
              children: [
                Image.asset(
                  'assets/icon/withdraw.png',
                  width: 16,
                  height: 16,
                  color: MyTheme.white,
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  LangText(context: context)
                      .getLocal()
                      .dashboard_money_withdraw,
                  style: TextStyle(
                    fontSize: 12,
                    color: MyTheme.white,
                  ),
                ),
              ],
            ),
          )),
    );
    featureList.add(
      InkWell(
          onTap: () {
            MyTransaction(context: context).push(PaymentHistory());
          },
          child: Container(
            // height: 40,
            child: Column(
              children: [
                Image.asset(
                  'assets/icon/payment_history.png',
                  width: 16,
                  height: 16,
                  color: MyTheme.white,
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  LangText(context: context)
                      .getLocal()
                      .dashboard_payment_history,
                  style: TextStyle(
                    fontSize: 12,
                    color: MyTheme.white,
                  ),
                ),
              ],
            ),
          )),
    );
    return featureList;
  }
}
