import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kudum_driver/common/location_update_service.dart';
import 'package:kudum_driver/pigeons/location_service.dart' as ls;
import 'package:kudum_driver/pigeons/location_service.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/providers/current_ride_provider.dart';
import 'package:kudum_driver/screens/chat/chat_screen.dart';
import 'package:kudum_driver/screens/chat/new_chat_screen.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:location/location.dart';

import '../../consts.dart';
import '../../models/data_from_current_ride.dart';
import '../../widgets/buttons.dart';

class CurrentRideScreen extends ConsumerStatefulWidget {
  final int rideId;
  static const route = "/currentRide";

  const CurrentRideScreen({
    super.key,
    required this.rideId,
  });

  @override
  ConsumerState<CurrentRideScreen> createState() => _CurrentRideScreenState();
}

class _CurrentRideScreenState extends ConsumerState<CurrentRideScreen> {
  final LatLng _initialPosition = const LatLng(26.4525, 87.2718);
  GoogleMapController? mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final Location _location = Location();
  LatLng? _currentLocation;
  LatLng? _fromLocation;
  LatLng? _toLocation;

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
  }

  void _requestLocationPermission() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    // Check if location services are enabled
    serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    // Check for location permissions
    permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    // Get current location and update map
    _location.onLocationChanged.listen((locationData) {
      _currentLocation = LatLng(locationData.latitude!, locationData.longitude!);
      _updateDriverLocationMarker();
      _fitMarkersToMap(); // Ensure all markers are visible
      _calculateDeviation();
    });
  }

  void _updateDriverLocationMarker() {
    if (mounted) {
      setState(() {
        _markers.removeWhere((m) => m.markerId == const MarkerId('driverLocation'));
        if (_currentLocation != null) {
          _markers.add(Marker(
            markerId: const MarkerId('driverLocation'),
            position: _currentLocation!,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ));
        }
      });
    }
  }

  void _drawPolyline(DataFromCurrentRide data) {
    const PolylineId polylineId = PolylineId('polyline');

    final Polyline polyline = Polyline(
      polylineId: polylineId,
      color: Colors.blue,
      width: 4,
      points: [
        LatLng(double.parse(data.fromLatitude), double.parse(data.fromLongitude)),
        LatLng(double.parse(data.toLatitude), double.parse(data.toLongitude)),
      ],
    );

    setState(() {
      _polylines.add(polyline);
    });
  }

  void _fitMarkersToMap() {
    if (_currentLocation == null || _fromLocation == null || _toLocation == null) return;

    LatLngBounds bounds = LatLngBounds(
      southwest: LatLng(
        _fromLocation!.latitude < _toLocation!.latitude ? _fromLocation!.latitude : _toLocation!.latitude,
        _fromLocation!.longitude < _toLocation!.longitude ? _fromLocation!.longitude : _toLocation!.longitude,
      ),
      northeast: LatLng(
        _fromLocation!.latitude > _toLocation!.latitude ? _fromLocation!.latitude : _toLocation!.latitude,
        _fromLocation!.longitude > _toLocation!.longitude ? _fromLocation!.longitude : _toLocation!.longitude,
      ),
    );

    // mapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
  }

  void _calculateDeviation() {
    if (_currentLocation != null && _fromLocation != null && _toLocation != null) {
      final distance = _calculateDistance(_fromLocation!, _toLocation!);
      final driverDistanceFromRoute = _calculateDistance(_currentLocation!, _toLocation!);
      final deviation = driverDistanceFromRoute - distance;

      print('Deviation: $deviation meters'); // Log deviation value for debugging
    }
  }

  double _calculateDistance(LatLng start, LatLng end) {
    const double earthRadius = 6371000; // meters
    double latDistance = _degreesToRadians(end.latitude - start.latitude);
    double lonDistance = _degreesToRadians(end.longitude - start.longitude);

    double a = (sin(latDistance / 2) * sin(latDistance / 2)) + cos(_degreesToRadians(start.latitude)) * cos(_degreesToRadians(end.latitude)) * (sin(lonDistance / 2) * sin(lonDistance / 2));

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(getCurrentRideProvider(widget.rideId));

    return data.when(
      data: (data) {
        _fromLocation = LatLng(double.parse(data.fromLatitude), double.parse(data.fromLongitude));
        _toLocation = LatLng(double.parse(data.toLatitude), double.parse(data.toLongitude));

        _markers.add(Marker(
          markerId: const MarkerId("from"),
          position: _fromLocation!,
        ));
        _markers.add(Marker(
          markerId: const MarkerId("to"),
          position: _toLocation!,
        ));

        _drawPolyline(data);
        _fitMarkersToMap();

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            backgroundColor: kPrimaryColor,
            onPressed: () => _showBottomSheet(data),
            child: const Icon(
              Icons.keyboard_arrow_up,
              color: Colors.white,
              size: 40,
            ),
          ),
          body: Stack(
            children: [
              GoogleMap(
                polylines: _polylines,
                markers: _markers,
                onMapCreated: (c) {
                  mapController = c;
                  _fitMarkersToMap(); // Adjust camera when map is created
                },
                initialCameraPosition: CameraPosition(
                  target: _initialPosition,
                  zoom: 14.0,
                ),
                myLocationEnabled: true,
                zoomControlsEnabled: false,
              ),
              const Positioned(
                left: 5,
                child: SafeArea(
                  child: BackButton(
                    color: Colors.white,
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(kPrimaryColor),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      error: (a, b) => Text(a.toString()),
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  void _showBottomSheet(DataFromCurrentRide data) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 600,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              RichText(
                text: TextSpan(children: [
                  const TextSpan(
                    text: 'Price',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(
                    // text: '  Rs.${price.toStringAsFixed(2)} ',
                    text: '${data.price}',
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Rider Info:",
                  style: kHeadline.copyWith(color: Colors.black),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(16),
                width: context.width,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.customer.fullname,
                                  style: kBodyText.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  data.customer.address,
                                  style: kBodyText,
                                ),
                                Text(
                                  data.customer.email,
                                  style: kBodyText.copyWith(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
                          child: CircleAvatar(
                            radius: 36,
                            backgroundImage: NetworkImage(
                              "https://static.vecteezy.com/system/resources/thumbnails/019/900/322/small/happy-young-cute-illustration-face-profile-png.png", // fallback image
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(4),
                width: context.width,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: kPrimaryColor,
                      child: IconButton(
                          onPressed: () {
                            context.push(
                              ChatScreen.route,
                              extra: data.id,
                            );
                          },
                          icon: const Icon(
                            Icons.chat_outlined,
                            color: Colors.white,
                          )),
                    ),
                    kHSpacer12,
                    CircleAvatar(
                      backgroundColor: Colors.red,
                      child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.add_ic_call_rounded,
                            color: Colors.white,
                          )),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(4),
                width: context.width,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(children: [
                    const TextSpan(
                      text: 'Price: ',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    TextSpan(
                      // text: '  Rs.${price.toStringAsFixed(2)} ',
                      text: data.price,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ]),
                ),
              ),
              KudumButton(
                  text: "Mark as Completed",
                  type: ButtonType.secondary,
                  onPressed: () {
                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }

                    // 2. Send a Firebase Notification for Payment Intent
                    ref.read(rideApiProvider).updateRideStatus(widget.rideId, RideStatus.Completed).then((v) {});

                    context.showSnackBar("Waiting for Payment");
                    context.pop();
                  }),
            ],
          ),
        );
      },
    );
  }
}
