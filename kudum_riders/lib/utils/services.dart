import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/models/geo_place_model.dart';

Future<GeoFeatureCollection?> qGetPlaces(String input) async {
  if (input.isNotEmpty) {
    final String url =
        "https://api.mapbox.com/geocoding/v5/mapbox.places/$input.json?access_token=&autocomplete=true&language=en&country=np";
    final response = await Dio().get(url);
    if (response.statusCode == 200) {
      final json = response.data;
      return GeoFeatureCollection.fromJson(json);
    }
  } else {
    return null;
  }
  return null;
}

void startLoading(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => const Center(
      child: CircularProgressIndicator(
        color: Colors.white,
      ),
    ),
  );
}

void endLoading(BuildContext context) {
  context.pop();
}
