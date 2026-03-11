class SubCategoryMaster {
  List<SubCategoryDetails>? _data;
  bool? _success;
  int? _status;

  SubCategoryMaster({List<SubCategoryDetails>? data, bool? success, int? status}) {
    if (data != null) {
      this._data = data;
    }
    if (success != null) {
      this._success = success;
    }
    if (status != null) {
      this._status = status;
    }
  }

  List<SubCategoryDetails>? get data => _data;

  set data(List<SubCategoryDetails>? data) => _data = data;

  bool? get success => _success;

  set success(bool? success) => _success = success;

  int? get status => _status;

  set status(int? status) => _status = status;

  SubCategoryMaster.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      _data = <SubCategoryDetails>[];
      json['data'].forEach((v) {
        _data!.add(new SubCategoryDetails.fromJson(v));
      });
    }
    _success = json['success'];
    _status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this._data != null) {
      data['data'] = this._data!.map((v) => v.toJson()).toList();
    }
    data['success'] = this._success;
    data['status'] = this._status;
    return data;
  }
}

class SubCategoryDetails {
  int? _id;
  String? _name;
  String? _banner;
  String? _icon;
  int? _numberOfChildren;
  Links? _links;

  SubCategoryDetails({
    int? id,
    String? name,
    String? banner,
    String? icon,
    int? numberOfChildren,
    Links? links,
  }) {
    _id = id;
    _name = name;
    _banner = banner;
    _icon = icon;
    _numberOfChildren = numberOfChildren;
    _links = links;
  }

  int? get id => _id;

  set id(int? id) => _id = id;

  String? get name => _name;

  set name(String? name) => _name = name;

  String? get banner => _banner;

  set banner(String? banner) => _banner = banner;

  String? get icon => _icon;

  set icon(String? icon) => _icon = icon;

  int? get numberOfChildren => _numberOfChildren;

  set numberOfChildren(int? numberOfChildren) =>
      _numberOfChildren = numberOfChildren;

  Links? get links => _links;

  set links(Links? links) => _links = links;

  SubCategoryDetails.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
    _banner = json['banner'];
    _icon = json['icon'];
    _numberOfChildren = json['number_of_children'];
    _links = json['links'] != null ? Links.fromJson(json['links']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['name'] = _name;
    data['banner'] = _banner;
    data['icon'] = _icon;
    data['number_of_children'] = _numberOfChildren;
    if (_links != null) {
      data['links'] = _links!.toJson();
    }
    return data;
  }
}

class Links {
  String? _products;
  String? _subCategories;

  Links({String? products, String? subCategories}) {
    _products = products;
    _subCategories = subCategories;
  }

  String? get products => _products;

  set products(String? products) => _products = products;

  String? get subCategories => _subCategories;

  set subCategories(String? subCategories) => _subCategories = subCategories;

  Links.fromJson(Map<String, dynamic> json) {
    _products = json['products'];
    _subCategories = json['sub_categories'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['products'] = _products;
    data['sub_categories'] = _subCategories;
    return data;
  }
}
