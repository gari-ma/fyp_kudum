import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/main.dart';
import 'package:riders_app/models/data_from_current_ride_model.dart';
import 'package:riders_app/models/review_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/current_ride_req_provider.dart';
import 'package:riders_app/screens/chat/new_chat_screen.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../consts.dart';
import '../../providers/user_data_provider.dart';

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
  late final GoogleMapController? mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  BitmapDescriptor? driverIcon;
  bool _isFetchingLocation = false; // To prevent simultaneous fetches


  @override
  void dispose() {
    // Cancel the timer when the widget is disposed
    mapController?.dispose();
    messageWs.socket
        ?.off("${widget.rideId}_ride_update", _handleIncomingLocationUpdates);
    super.dispose();
  }

  // Use websocket instead
  void _startLocationPolling() {
    print("${widget.rideId}_ride_update");
    messageWs.socket
        ?.on("${widget.rideId}_ride_update", _handleIncomingLocationUpdates);
  }

  void _handleIncomingLocationUpdates(dynamic data) {
    print(data);
    setState(() {
      _markers
          .removeWhere((m) => m.markerId == const MarkerId('driverPosition'));
      _markers.add(Marker(
        markerId: const MarkerId("driverPosition"),
        position: LatLng(data["latitude"], data["longitude"]),
        icon: driverIcon ?? BitmapDescriptor.defaultMarker,
      ));

      mapController?.animateCamera(
          CameraUpdate.newLatLng(LatLng(data["latitude"], data["longitude"])));
    });
  }

  @override
  void initState() {
    BitmapDescriptor.asset(const ImageConfiguration(size: Size(48, 48)),
            'assets/driver_icon.png')
        .then((v) {
      driverIcon = v;
    });
    _startLocationPolling();
    super.initState();
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      // Handle the error, e.g., show a message to the user
      print('Could not launch $phoneNumber');
    }
  }

  void _drawPolyline(DataFromCurrentRide data) {
    const PolylineId polylineId = PolylineId('polyline');

    final Polyline polyline = Polyline(
      polylineId: polylineId,
      color: Colors.blue,
      width: 4,
      points: [
        LatLng(
            double.parse(data.fromLatitude), double.parse(data.fromLongitude)),
        LatLng(double.parse(data.toLatitude), double.parse(data.toLongitude)),
      ],
    );

    setState(() {
      _polylines.add(polyline);
    });
  }

  void _showBottomSheet(DataFromCurrentRide data) {
    print(data);
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 600,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Driver Info:",
                    style: kHeadline.copyWith(color: Colors.black),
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
                        offset: const Offset(0, 3),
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
                                    data.driver.name,
                                    style: kBodyText.copyWith(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    data.driver.residentialAddress,
                                    style: kBodyText,
                                  ),
                                  Text(
                                    "${data.driver.driverYearsExperience} years of experience",
                                    style:
                                        kBodyText.copyWith(color: Colors.grey),
                                  ),
                                  Text(
                                    "${data.driver.residentialAddress} ",
                                    style:
                                        kBodyText.copyWith(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 8),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundImage: NetworkImage(data.driver.ppPhoto
                                  // "https://static.vecteezy.com/system/resources/thumbnails/019/900/322/small/happy-young-cute-illustration-face-profile-png.png", // fallback image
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
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: kPrimaryColor,
                        child: IconButton(
                            onPressed: () {
                              context.push(ChatScreen.route, extra: data.id);
                            },
                            icon: const Icon(
                              Icons.chat_outlined,
                              color: Colors.white,
                              size: 36,
                            )),
                      ),
                      kHSpacer12,
                      kHSpacer12,
                      kHSpacer12,
                      kHSpacer12,
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.red,
                        child: IconButton(
                            onPressed: () {
                              var phoneNumber = '+9779862296412';
                              _makePhoneCall(phoneNumber);
                            },
                            icon: const Icon(
                              Icons.add_ic_call_rounded,
                              color: Colors.white,
                              size: 32,
                            )),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.all(4),
                  width: context.width,
                  padding: const EdgeInsets.symmetric(
                      vertical: 20.0, horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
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
                        text:
                            '  Rs.${double.parse(data.price.toString()).toStringAsFixed(2)} ',
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ]),
                  ),
                ),
                kVSpacer16,
              ],
            ),
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final data = ref.watch(getCurrentRideProvider(widget.rideId));

    return data.when(
        data: (data) {
          // Add markers
          _markers.add(Marker(
            markerId: const MarkerId("from"),
            position: LatLng(double.parse(data.fromLatitude),
                double.parse(data.fromLongitude)),
          ));
          _markers.add(Marker(
            markerId: const MarkerId("to"),
            position: LatLng(
                double.parse(data.toLatitude), double.parse(data.toLongitude)),
          ));

          _drawPolyline(data);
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
                  },
                  zoomControlsEnabled: false,
                  initialCameraPosition: CameraPosition(
                    target: LatLng(double.parse(data.fromLatitude),
                        double.parse(data.fromLongitude)),
                    zoom: 20.0,
                  ),
                  mapType: MapType.normal,
                ),
                const Positioned(
                  left: 5,
                  child: SafeArea(
                    child: BackButton(
                      color: Colors.white,
                      style: ButtonStyle(
                          backgroundColor:
                              WidgetStatePropertyAll(kPrimaryColor)),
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
            ));
  }
}
