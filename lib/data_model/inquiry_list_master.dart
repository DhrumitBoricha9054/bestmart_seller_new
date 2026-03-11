class InquiryListMaster {
  bool? _success;
  int? _status;
  String? _message;
  int? _inquiryUnreadCount;
  int? _totalInquiryCount;
  List<InquiryDetails>? _data;

  InquiryListMaster(
      {bool? success,
      int? status,
      String? message,
      List<InquiryDetails>? data}) {
    _success = success;
    _status = status;
    _message = message;
    _data = data;
  }

  int? get totalInquiryCount => _totalInquiryCount;

  set totalInquiryCount(int? value) {
    _totalInquiryCount = value;
  }

  int get inquiryUnreadCount => _inquiryUnreadCount ?? 0;

  set inquiryUnreadCount(int value) {
    _inquiryUnreadCount = value;
  }

  bool? get success => _success;

  set success(bool? success) => _success = success;

  int? get status => _status;

  set status(int? status) => _status = status;

  String? get message => _message;

  set message(String? message) => _message = message;

  List<InquiryDetails>? get data => _data;

  set data(List<InquiryDetails>? data) => _data = data;

  InquiryListMaster.fromJson(Map<String, dynamic> json) {
    _success = json['success'];
    _status = json['status'];
    _message = json['message'];
    _totalInquiryCount = json['totalInquiryCount'];
    _inquiryUnreadCount = json['unReadInquiryCount'];
    if (json['data'] != null) {
      _data = <InquiryDetails>[];
      json['data'].forEach((v) {
        _data?.add(new InquiryDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this._success;
    data['status'] = this._status;
    data['message'] = this._message;
    data['totalInquiryCount'] = this._totalInquiryCount;
    data['unReadInquiryCount'] = this._inquiryUnreadCount;
    if (this._data != null) {
      data['data'] = this._data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class InquiryDetails {
  int? _inquiryId;
  String? _distance;
  String? _inquiryDate;
  CustomerInfo? _customerInfo;
  ProductInfo? _productInfo;
  SubCategoryInfo? _subCategoryInfo;
  int? _isRead;

  InquiryDetails(
      {int? inquiryId, CustomerInfo? customerInfo, ProductInfo? productInfo}) {
    _inquiryId = inquiryId;
    _customerInfo = customerInfo;
    _productInfo = productInfo;
  }

  SubCategoryInfo? get subCategoryInfo => _subCategoryInfo;

  set subCategoryInfo(SubCategoryInfo? value) {
    _subCategoryInfo = value;
  }

  int? get isRead => _isRead;

  set isRead(int? value) {
    _isRead = value;
  }

  String? get inquiryDate => _inquiryDate;

  set inquiryDate(String? value) {
    _inquiryDate = value;
  }

  String? get distance => _distance;

  set distance(String? value) {
    _distance = value;
  }

  int? get inquiryId => _inquiryId;

  set inquiryId(int? inquiryId) => _inquiryId = inquiryId;

  CustomerInfo? get customerInfo => _customerInfo;

  set customerInfo(CustomerInfo? customerInfo) => _customerInfo = customerInfo;

  ProductInfo? get productInfo => _productInfo;

  set productInfo(ProductInfo? productInfo) => _productInfo = productInfo;

  InquiryDetails.fromJson(Map<String, dynamic> json) {
    _inquiryId = json['inquiryId'];
    _distance = json['Distance']?.toString() ?? "0.0";
    _inquiryDate = json['created_at'];
    _isRead = json['isRead'];
    _customerInfo = json['customerInfo'] != null
        ? CustomerInfo.fromJson(json['customerInfo'])
        : null;
    _productInfo = json['productInfo'] != null
        ? ProductInfo.fromJson(json['productInfo'])
        : null;
    _subCategoryInfo = json['subCategoryInfo'] != null
        ? SubCategoryInfo.fromJson(json['subCategoryInfo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inquiryId'] = _inquiryId;
    data['Distance'] = _distance;
    data['created_at'] = _inquiryDate;
    data['isRead'] = _isRead;
    if (_customerInfo != null) {
      data['customerInfo'] = _customerInfo!.toJson();
    }
    if (_productInfo != null) {
      data['productInfo'] = _productInfo!.toJson();
    }
    if (_subCategoryInfo != null) {
      data['subCategoryInfo'] = _subCategoryInfo!.toJson();
    }
    return data;
  }
}

class CustomerInfo {
  String? _name;
  String? _image;
  String? _address;
  String? _userId;
  String? _mobile;
  String? _lat;
  String? _long;

  CustomerInfo({String? name, String? image, String? address}) {
    _name = name;
    _image = image;
    _address = address;
  }

  String? get userId => _userId;

  set userId(String? value) {
    _userId = value;
  }

  String? get name => _name;

  set name(String? name) => _name = name;

  String? get image => _image;

  set image(String? image) => _image = image;

  String? get address => _address;

  set address(String? address) => _address = address;

  String? get lat => _lat;

  set lat(String? value) {
    _lat = value;
  }

  String? get mobile => _mobile;

  set mobile(String? value) {
    _mobile = value;
  }

  CustomerInfo.fromJson(Map<String, dynamic> json) {
    _name = json['name'];
    _image = json['image'];
    _address = json['address'];
    _userId = json['userId']?.toString();
    _mobile = json['mobile']?.toString();
    _lat = json['lattitude']?.toString() ?? "0.0";
    _long = json['longitude']?.toString() ?? "0.0";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = _name;
    data['image'] = _image;
    data['address'] = _address;
    data['userId'] = _userId;
    data['mobile'] = _mobile;
    data['lattitude'] = _lat ?? "0.0";
    data['longitude'] = _long ?? "0.0";
    return data;
  }

  String? get long => _long;

  set long(String? value) {
    _long = value;
  }
}

class ProductInfo {
  String? _productName;
  String? _productPrice;
  String? _productImage;
  String? _subCategory;

  ProductInfo(
      {String? productName, String? productPrice, String? productImage}) {
    _productName = productName;
    _productPrice = productPrice;
    _productImage = productImage;
  }

  String? get subCategory => _subCategory;

  set subCategory(String? value) {
    _subCategory = value;
  }

  String? get productName => _productName;

  set productName(String? productName) => _productName = productName;

  String? get productPrice => _productPrice;

  set productPrice(String? productPrice) => _productPrice = productPrice;

  String? get productImage => _productImage;

  set productImage(String? productImage) => _productImage = productImage;

  ProductInfo.fromJson(Map<String, dynamic> json) {
    _productName = json['productName'];
    _productPrice = json['productPrice']?.toString();
    _productImage = json['productImage'];
    _subCategory = json['subCategory'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productName'] = _productName;
    data['productPrice'] = _productPrice;
    data['productImage'] = _productImage;
    data['subCategory'] = _subCategory;
    return data;
  }
}

class SubCategoryInfo {
  String? _subCategoryName;
  String? _subCategoryId;

  SubCategoryInfo({String? subCategoryName, String? subCategoryId}) {
    _subCategoryName = subCategoryName;
    _subCategoryId = subCategoryId;
  }

  String? get subCategoryName => _subCategoryName;

  set subCategoryName(String? value) {
    _subCategoryName = value;
  }

  String? get subCategoryId => _subCategoryId;

  set subCategoryId(String? value) {
    _subCategoryId = value;
  }

  SubCategoryInfo.fromJson(Map<String, dynamic> json) {
    _subCategoryName = json['subCategoryName'];
    _subCategoryId = json['subCategoryId']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subCategoryName'] = _subCategoryName;
    data['subCategoryId'] = _subCategoryId;
    return data;
  }
}
