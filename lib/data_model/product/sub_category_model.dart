class SubCategoryModel {
  List<SubCategoryD>? data;

  SubCategoryModel({this.data});

  SubCategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SubCategoryD>[]; // Initialize as an empty list if not null
      json['data'].forEach((v) {
        data!.add(SubCategoryD.fromJson(v)); // Use '!' to assert that data is not null
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList(); // Use '!' to assert that this.data is not null
    }
    return data;
  }
}


class SubCategoryD {
  int? id;
  String? name;

  SubCategoryD({this.id, this.name});

  SubCategoryD.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
