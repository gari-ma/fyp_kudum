import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/common/location_update_service.dart';
import 'package:kudum_driver/pigeons/location_service.dart';
import 'package:kudum_driver/utils/extensions.dart';

import '../../providers/base_providers.dart';

class GoOnlineButton extends ConsumerStatefulWidget {
  final bool isOnline;

  const GoOnlineButton({super.key, required this.isOnline});

  @override
  ConsumerState<GoOnlineButton> createState() => _GoOnlineButtonState();
}

class _GoOnlineButtonState extends ConsumerState<GoOnlineButton> {
  late bool isOnline;
  bool isLoading = false;

  @override
  void initState() {
    isOnline = widget.isOnline;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: isOnline ? Colors.green : Colors.red,
          ),
          child: Text(
            isOnline ? "Online" : "Offline",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ElevatedButton.icon(
          onPressed: () {
            if (!isLoading) {
              isLoading = true;
              setState(() {});
              isOnline = !isOnline;
              if (isOnline) {
                // start the location
                LocationService loc = LocationService();
                loc.startLocationUpdates("5");

                LocationUpdateListener.setUp(
                    DriverLocationUpdateForNonRideListener2());
              } else {
                // stop the location
                LocationService loc = LocationService();
                loc.stopLocationUpdates();
              }
              ref.read(userApiProvider).toggleOnlineStatus(isOnline).then((v) {
                if (v) {
                  setState(() {});
                  context.showSnackBar("Done!");
                } else {
                  isOnline = !isOnline;
                  setState(() {});
                  context.showSnackBar(
                      "Can not toggle online status! Please try again later!");
                }
                setState(() {
                  isLoading = false;
                });
              }).catchError((c) {
                setState(() {
                  isOnline != isOnline;
                  context.showSnackBar(
                      "Can not toggle online status! Please try again later!");
                  isLoading = false;
                });
              });
            }
          },
          icon: isLoading
              ? const SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ))
              : const Icon(Icons.online_prediction, color: Colors.white),
          label: Text(isOnline ? 'Go Offline' : 'Go Online',
              style: const TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: isOnline ? Colors.red : Colors.green,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}
