import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

mixin PolylineMixin {
  String googleAPiKey = "AIzaSyDpALFRk5IfEq7RgPZOgBJGGus8bZP_--Q";
  Map<PolylineId, Polyline> polylines = {};

  List<LatLng> polylineCoordinates = [];
  PolylinePoints polylinePoints = PolylinePoints();

  void getPolyline(Marker? fromLocation, Marker? toLocation, var f) async {
    polylineCoordinates.clear();
    polylines.clear();
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleAPiKey,
      request: PolylineRequest(
        origin: PointLatLng(fromLocation!.position.latitude, fromLocation!.position.longitude),
        destination: PointLatLng(toLocation!.position.latitude, toLocation!.position.longitude),
        mode: TravelMode.driving,
      ),
    );
    if (result.points.isNotEmpty) {
      for (var point in result.points) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      }
      addPolyLine(f);
    }
  }

  addPolyLine(var f) {
    PolylineId id = const PolylineId("poly");
    Polyline polyline = Polyline(
      polylineId: id,
      color: Colors.blue,
      width: 3,
      points: polylineCoordinates,
    );
    polylines[id] = polyline;
    f();
  }

  //converts latlong to address using geocoding
  Future<void> getAddressFromLatLng(LatLng position, bool fromClicked, TextEditingController startAddressController, TextEditingController destinationAddressController) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String completeAddress = '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';
        if (fromClicked) {
          startAddressController.text = completeAddress;
        } else {
          destinationAddressController.text = completeAddress;
        }
      }
    } catch (e) {
      print(e);
    }
  }
}
