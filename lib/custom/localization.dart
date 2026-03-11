import 'package:active_ecommerce_seller_app/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';

class LangText{
  BuildContext context;

  LangText({required this.context});

  AppLocalizations getLocal(){
    return AppLocalizations.of(context)!;
  }
}