// To parse this JSON data, do
//
//     final googleLocationAutoCompleteResponse = googleLocationAutoCompleteResponseFromJson(jsonString);

import 'dart:convert';


GoogleLocationAutoCompleteResponse googleLocationAutoCompleteResponseFromJson(String str) => GoogleLocationAutoCompleteResponse.fromJson(json.decode(str));

String googleLocationAutoCompleteResponseToJson(GoogleLocationAutoCompleteResponse data) => json.encode(data.toJson());

class GoogleLocationAutoCompleteResponse {
  GoogleLocationAutoCompleteResponse({
    required this.predictions,
    required this.status,
  });

  List<Prediction> predictions;
  String status;

  factory GoogleLocationAutoCompleteResponse.fromJson(Map<String, dynamic> json) => GoogleLocationAutoCompleteResponse(
    predictions: List<Prediction>.from(json["predictions"].map((x) => Prediction.fromJson(x))),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "predictions": List<dynamic>.from(predictions.map((x) => x.toJson())),
    "status": status,
  };
}

class Prediction {
  Prediction({
    this.description,
    this.matchedSubstrings,
    this.placeId,
    this.reference,
    this.structuredFormatting,
    this.terms,
    this.types,
  });

  String? description;
  List<MatchedSubstring>? matchedSubstrings;
  String? placeId;
  String? reference;
  StructuredFormatting? structuredFormatting;
  List<Term>? terms;
  List<String>? types;

  factory Prediction.fromJson(Map<String, dynamic> json) => Prediction(
    description: json["description"],
    matchedSubstrings: json["matched_substrings"] != null ? List<MatchedSubstring>.from(json["matched_substrings"].map((x) => MatchedSubstring.fromJson(x))) : null,
    placeId: json["place_id"],
    reference: json["reference"],
    structuredFormatting: json["structured_formatting"] != null ? StructuredFormatting.fromJson(json["structured_formatting"]) : null,
    terms: json["terms"] != null ? List<Term>.from(json["terms"].map((x) => Term.fromJson(x))) : null,
    types: json["types"] != null ? List<String>.from(json["types"].map((x) => x)) : null,
  );

  Map<String, dynamic> toJson() => {
    "description": description,
    "matched_substrings": matchedSubstrings != null ? List<dynamic>.from(matchedSubstrings!.map((x) => x.toJson())) : null,
    "place_id": placeId,
    "reference": reference,
    "structured_formatting": structuredFormatting?.toJson(),
    "terms": terms != null ? List<dynamic>.from(terms!.map((x) => x.toJson())) : null,
    "types": types != null ? List<dynamic>.from(types!.map((x) => x)) : null,
  };
}

class MatchedSubstring {
  MatchedSubstring({
    this.length,
    this.offset,
  });

  int? length;
  int? offset;

  factory MatchedSubstring.fromJson(Map<String, dynamic> json) => MatchedSubstring(
    length: json["length"],
    offset: json["offset"],
  );

  Map<String, dynamic> toJson() => {
    "length": length,
    "offset": offset,
  };
}

class StructuredFormatting {
  StructuredFormatting({
    this.mainText,
    this.mainTextMatchedSubstrings,
    this.secondaryText,
  });

  String? mainText;
  List<MatchedSubstring>? mainTextMatchedSubstrings;
  String? secondaryText;

  factory StructuredFormatting.fromJson(Map<String, dynamic> json) => StructuredFormatting(
    mainText: json["main_text"],
    mainTextMatchedSubstrings: json["main_text_matched_substrings"] != null ? List<MatchedSubstring>.from(json["main_text_matched_substrings"].map((x) => MatchedSubstring.fromJson(x))) : null,
    secondaryText: json["secondary_text"],
  );

  Map<String, dynamic> toJson() => {
    "main_text": mainText,
    "main_text_matched_substrings": mainTextMatchedSubstrings != null ? List<dynamic>.from(mainTextMatchedSubstrings!.map((x) => x.toJson())) : null,
    "secondary_text": secondaryText,
  };
}

class Term {
  Term({
    this.offset,
    this.value,
  });

  int? offset;
  String? value;

  factory Term.fromJson(Map<String, dynamic> json) => Term(
    offset: json["offset"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "offset": offset,
    "value": value,
  };
}

