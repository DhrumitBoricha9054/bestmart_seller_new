class VerifyCouponMaster {
  bool? success;
  String? message;
  CouponData? data;

  VerifyCouponMaster({this.success, this.message, this.data});

  VerifyCouponMaster.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? CouponData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'success': success,
      'message': message,
    };
    if (this.data != null) {
      data['data'] = this.data!.toJson(); // Ensure data is not null before calling toJson()
    }
    return data;
  }
}

class CouponData {
  String? discountAmount;
  String? tAmount;

  CouponData({this.discountAmount, this.tAmount});

  CouponData.fromJson(Map<String, dynamic> json) {
    discountAmount = json['discount_amount'].toString();
    tAmount = json['t_amount'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['discount_amount'] = this.discountAmount;
    data['t_amount'] = this.tAmount;
    return data;
  }
}