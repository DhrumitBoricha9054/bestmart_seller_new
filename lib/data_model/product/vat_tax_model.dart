import 'package:active_ecommerce_seller_app/const/dropdown_models.dart';
import 'package:flutter/material.dart';

class VatTaxModel {
  String? id;
  String? name;

  VatTaxModel(this.id, this.name);
}

class VatTaxViewModel {
  VatTaxModel? vatTaxModel;
  TextEditingController? amount;
  List<CommonDropDownItem>? items;
  CommonDropDownItem? selectedItem;

  VatTaxViewModel(this.vatTaxModel, this.items,
      {CommonDropDownItem? selectedItem, String? amount}) {
    this.amount = TextEditingController(text: amount ?? "0");
    this.selectedItem = selectedItem ?? items?.first;
  }
}
