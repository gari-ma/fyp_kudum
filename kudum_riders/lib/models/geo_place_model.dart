import 'dart:convert';

class GeoFeatureCollection {
  final String type;
  final List<String> query;
  final List<GeoFeature> features;
  final String attribution;

  GeoFeatureCollection({
    required this.type,
    required this.query,
    required this.features,
    required this.attribution,
  });

  factory GeoFeatureCollection.fromJson(Map<String, dynamic> json) {
    return GeoFeatureCollection(
      type: json['type'],
      query: List<String>.from(json['query']),
      features: (json['features'] as List)
          .map((feature) => GeoFeature.fromJson(feature))
          .toList(),
      attribution: json['attribution'],
    );
  }
}

class GeoFeature {
  final String id;
  final String type;
  final List<String> placeType;
  final double relevance;
  final GeoProperties properties;
  final String textEn;
  final String placeNameEn;
  final String text;
  final String placeName;
  final List<double>? bbox;
  final List<double> center;
  final GeoGeometry geometry;
  final List<GeoContext> context;

  GeoFeature({
    required this.id,
    required this.type,
    required this.placeType,
    required this.relevance,
    required this.properties,
    required this.textEn,
    required this.placeNameEn,
    required this.text,
    required this.placeName,
    this.bbox,
    required this.center,
    required this.geometry,
    required this.context,
  });

  factory GeoFeature.fromJson(Map<String, dynamic> json) {
    return GeoFeature(
      id: json['id'],
      type: json['type'],
      placeType: List<String>.from(json['place_type']),
      relevance: json['relevance'].toDouble(),
      properties: GeoProperties.fromJson(json['properties']),
      textEn: json['text_en'],
      placeNameEn: json['place_name_en'],
      text: json['text'],
      placeName: json['place_name'],
      bbox: json['bbox'] != null
          ? List<double>.from(json['bbox'].map((x) => x.toDouble()))
          : null,
      center: List<double>.from(json['center'].map((x) => x.toDouble())),
      geometry: GeoGeometry.fromJson(json['geometry']),
      context: (json['context'] as List)
          .map((ctx) => GeoContext.fromJson(ctx))
          .toList(),
    );
  }
}

class GeoProperties {
  final String mapboxId;
  final String? wikidata;

  GeoProperties({
    required this.mapboxId,
    this.wikidata,
  });

  factory GeoProperties.fromJson(Map<String, dynamic> json) {
    return GeoProperties(
      mapboxId: json['mapbox_id'],
      wikidata: json['wikidata'],
    );
  }
}

class GeoGeometry {
  final String type;
  final List<double> coordinates;

  GeoGeometry({
    required this.type,
    required this.coordinates,
  });

  factory GeoGeometry.fromJson(Map<String, dynamic> json) {
    return GeoGeometry(
      type: json['type'],
      coordinates: List<double>.from(json['coordinates'].map((x) => x.toDouble())),
    );
  }
}

class GeoContext {
  final String id;
  final String mapboxId;
  final String? wikidata;
  final String? shortCode;
  final String textEn;
  final String? languageEn;
  final String text;
  final String? language;

  GeoContext({
    required this.id,
    required this.mapboxId,
    this.wikidata,
    this.shortCode,
    required this.textEn,
    this.languageEn,
    required this.text,
    this.language,
  });

  factory GeoContext.fromJson(Map<String, dynamic> json) {
    return GeoContext(
      id: json['id'],
      mapboxId: json['mapbox_id'],
      wikidata: json['wikidata'],
      shortCode: json['short_code'],
      textEn: json['text_en'],
      languageEn: json['language_en'],
      text: json['text'],
      language: json['language'],
    );
  }
}
