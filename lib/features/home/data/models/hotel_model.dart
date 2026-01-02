import 'dart:convert';

import '../../../../core/base/models/base_model.dart';

class HotelModel {
  String? name;
  String? key;
  String? accommodationType;
  String? url;
  ReviewSummary? reviewSummary;
  PriceRanges? priceRanges;
  Geo? geo;
  String? image;
  List<String>? mentions;
  List<String>? merchandisingLabels;

  HotelModel({
    this.name,
    this.key,
    this.accommodationType,
    this.url,
    this.reviewSummary,
    this.priceRanges,
    this.geo,
    this.image,
    this.mentions,
    this.merchandisingLabels,
  });

  HotelModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    key = json['key'];
    accommodationType = json['accommodation_type'];
    url = json['url'];
    reviewSummary =
        json['review_summary'] != null
            ? new ReviewSummary.fromJson(json['review_summary'])
            : null;
    priceRanges =
        json['price_ranges'] != null
            ? new PriceRanges.fromJson(json['price_ranges'])
            : null;
    geo = json['geo'] != null ? new Geo.fromJson(json['geo']) : null;
    image = json['image'];
    mentions = json['mentions'].cast<String>();
    merchandisingLabels = json['merchandising_labels'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['key'] = this.key;
    data['accommodation_type'] = this.accommodationType;
    data['url'] = this.url;
    if (this.reviewSummary != null) {
      data['review_summary'] = this.reviewSummary!.toJson();
    }
    if (this.priceRanges != null) {
      data['price_ranges'] = this.priceRanges!.toJson();
    }
    if (this.geo != null) {
      data['geo'] = this.geo!.toJson();
    }
    data['image'] = this.image;
    data['mentions'] = this.mentions;
    data['merchandising_labels'] = this.merchandisingLabels;
    return data;
  }
}

class Geo extends BaseModel {
  double latitude = 0.0;
  double longitude = 0.0;

  Geo({this.latitude = 0.0, this.longitude = 0.0});

  Geo.fromJson(Map<String, dynamic> json) {
    latitude = safeDouble(json['latitude']);
    longitude = safeDouble(json['longitude']);
  }

  Map<String, dynamic> toJson() {
    return {'latitude': latitude, 'longitude': longitude};
  }
}

class ReviewSummary extends BaseModel {
  double rating = 0.0;
  int count = 0;

  ReviewSummary({this.rating = 0.0, this.count = 0});

  ReviewSummary.fromJson(Map<String, dynamic> json) {
    rating = safeDouble(json['rating']);
    count = safeInt(json['count']);
  }

  Map<String, dynamic> toJson() {
    return {'rating': rating, 'count': count};
  }
}

class PriceRanges extends BaseModel {
  int? maximum;
  int? minimum;

  PriceRanges({this.maximum, this.minimum});

  PriceRanges.fromJson(Map<String, dynamic> json) {
    maximum = json['maximum'];
    minimum = json['minimum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['maximum'] = this.maximum;
    data['minimum'] = this.minimum;
    return data;
  }
}



extension HotelDbMapper on HotelModel {
  Map<String, dynamic> toDbMap(int userId) {
    return {
      'hotel_key': key,
      'user_id': userId,
      'hotel_json': jsonEncode(toJson()),
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  static HotelModel fromDbMap(Map<String, dynamic> map) {
    final jsonMap = jsonDecode(map['hotel_json']);
    return HotelModel.fromJson(jsonMap);
  }
}
