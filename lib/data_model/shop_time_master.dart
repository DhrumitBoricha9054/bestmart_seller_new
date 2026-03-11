class ShopTimeMaster {
  bool? result;
  int? status;
  List<ShopTimeData>? data;

  ShopTimeMaster({this.result, this.status, this.data});

  ShopTimeMaster.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    status = json['status'];
    if (json['data'] != null) {
      data = <ShopTimeData>[];
      json['data'].forEach((v) {
        data!.add(new ShopTimeData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['result'] = this.result;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShopTimeData {
  int? id;
  String? day;
  String? firstOpenTime;
  String? firstCloseTime;
  String? secondOpenTime;
  String? secondCloseTime;
  bool? isClosed;
  bool? isLunch;

  ShopTimeData(
      {this.id,
        this.day,
        this.firstOpenTime,
        this.firstCloseTime,
        this.secondOpenTime,
        this.secondCloseTime,
        this.isClosed,
        this.isLunch});

  ShopTimeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    day = json['day'];
    firstOpenTime = json['first_open_time'];
    firstCloseTime = json['first_close_time'];
    secondOpenTime = json['second_open_time'];
    secondCloseTime = json['second_close_time'];
    isClosed = json['is_closed'];
    isLunch = json['is_lunch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['day'] = this.day;
    data['first_open_time'] = this.firstOpenTime;
    data['first_close_time'] = this.firstCloseTime;
    data['second_open_time'] = this.secondOpenTime;
    data['second_close_time'] = this.secondCloseTime;
    data['is_closed'] = this.isClosed;
    data['is_lunch'] = this.isLunch;
    return data;
  }
}
