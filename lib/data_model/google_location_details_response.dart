// To parse this JSON data, do
//
//     final googleLocationDetailsResponse = googleLocationDetailsResponseFromJson(jsonString);

import 'dart:convert';

GoogleLocationDetailsResponse googleLocationDetailsResponseFromJson(
        String str) =>
    GoogleLocationDetailsResponse.fromJson(json.decode(str));

String googleLocationDetailsResponseToJson(
        GoogleLocationDetailsResponse data) =>
    json.encode(data.toJson());

class GoogleLocationDetailsResponse {
  GoogleLocationDetailsResponse({
    this.htmlAttributions,
    this.result,
    this.status,
  });

  List<dynamic>? htmlAttributions;
  Result? result;
  String? status;

  factory GoogleLocationDetailsResponse.fromJson(Map<String, dynamic> json) {
    return GoogleLocationDetailsResponse(
      htmlAttributions: json["html_attributions"] != null
          ? List<dynamic>.from(json["html_attributions"].map((x) => x))
          : null,
      result: json["result"] != null ? Result.fromJson(json["result"]) : null,
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      "status": status,
    };
    if (htmlAttributions != null) {
      data["html_attributions"] =
          List<dynamic>.from(htmlAttributions!.map((x) => x));
    }
    if (result != null) {
      data["result"] = result!.toJson();
    }
    return data;
  }
}

class Result {
  Result({
    this.addressComponents,
    this.formattedAddress,
    this.geometry,
    this.placeId,
    this.reference,
    this.types,
    this.url,
    this.utcOffset,
    this.vicinity,
  });

  List<AddressComponent>? addressComponents;
  String? formattedAddress;
  Geometry? geometry;
  String? placeId;
  String? reference;
  List<String>? types;
  String? url;
  int? utcOffset;
  String? vicinity;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      addressComponents: json["address_components"] != null
          ? List<AddressComponent>.from(json["address_components"]
              .map((x) => AddressComponent.fromJson(x)))
          : null,
      formattedAddress: json["formatted_address"],
      geometry:
          json["geometry"] != null ? Geometry.fromJson(json["geometry"]) : null,
      placeId: json["place_id"],
      reference: json["reference"],
      types: json["types"] != null
          ? List<String>.from(json["types"].map((x) => x))
          : null,
      url: json["url"],
      utcOffset: json["utc_offset"],
      vicinity: json["vicinity"],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      "formatted_address": formattedAddress,
      "place_id": placeId,
      "reference": reference,
      "url": url,
      "utc_offset": utcOffset,
      "vicinity": vicinity,
    };
    if (addressComponents != null) {
      data["address_components"] =
          List<dynamic>.from(addressComponents!.map((x) => x.toJson()));
    }
    if (geometry != null) {
      data["geometry"] = geometry!.toJson();
    }
    if (types != null) {
      data["types"] = List<dynamic>.from(types!.map((x) => x));
    }
    return data;
  }
}

class AddressComponent {
  AddressComponent({
    this.longName,
    this.shortName,
    this.types,
  });

  String? longName;
  String? shortName;
  List<String>? types;

  factory AddressComponent.fromJson(Map<String, dynamic> json) {
    return AddressComponent(
      longName: json["long_name"],
      shortName: json["short_name"],
      types: json["types"] != null
          ? List<String>.from(json["types"].map((x) => x))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      "long_name": longName,
      "short_name": shortName,
    };
    if (types != null) {
      data["types"] = List<dynamic>.from(types!.map((x) => x));
    }
    return data;
  }
}

class Geometry {
  Geometry({
    this.location,
    this.viewport,
  });

  Location? location;
  Viewport? viewport;

  factory Geometry.fromJson(Map<String, dynamic> json) {
    return Geometry(
      location:
          json['location'] != null ? Location.fromJson(json['location']) : null,
      viewport:
          json['viewport'] != null ? Viewport.fromJson(json['viewport']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (location != null) {
      data['location'] = location!.toJson();
    }
    if (viewport != null) {
      data['viewport'] = viewport!.toJson();
    }
    return data;
  }
}

class Location {
  Location({
    this.lat,
    this.lng,
  });

  double? lat;
  double? lng;

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        lat: json["lat"].toDouble(),
        lng: json["lng"].toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
      };
}

class Viewport {
  Viewport({
    this.northeast,
    this.southwest,
  });

  Location? northeast;
  Location? southwest;

  factory Viewport.fromJson(Map<String, dynamic> json) {
    return Viewport(
      northeast: json['northeast'] != null
          ? Location.fromJson(json['northeast'])
          : null,
      southwest: json['southwest'] != null
          ? Location.fromJson(json['southwest'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (northeast != null) {
      data['northeast'] = northeast!.toJson();
    }
    if (southwest != null) {
      data['southwest'] = southwest!.toJson();
    }
    return data;
  }
}
