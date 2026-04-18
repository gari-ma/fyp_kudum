import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/data_to_driver.dart';
import 'package:riders_app/models/driver_model.dart';
import 'package:riders_app/providers/nearest_driver_provider.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:shimmer/shimmer.dart';

import '../../providers/base_providers.dart';
import 'driver_selection_screen_model.dart';

class DriversSelectionScreen extends ConsumerStatefulWidget {
  final DriverSelectionScreenModel driverSelectionScreenModel;

  static const route = "/drivers/select";

  const DriversSelectionScreen(this.driverSelectionScreenModel, {super.key});

  @override
  ConsumerState<DriversSelectionScreen> createState() => _DriversSelectionScreenState();
}

class _DriversSelectionScreenState extends ConsumerState<DriversSelectionScreen> {
  bool isViewInMapSelected = false;
  final LatLng _initialPosition = const LatLng(26.4525, 87.2718);
  late final GoogleMapController? mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  BitmapDescriptor? driverIcon;

  void _rideRequest(DataToDriver data) {
    var x = ref.read(rideRequestApiProvider);
    x.requestDriver(data).then((v) {
      if (mounted) {
        context.showSnackBar(v);
      }
    });
    //TODO:: ride accept navai accepted vayera push hunxa . should check conditions.
  }

  @override
  void initState() {
    BitmapDescriptor.asset(const ImageConfiguration(size: Size(48, 48)), 'assets/driver_icon.png').then((v) {
      driverIcon = v;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final fetchedDriver = ref.watch(
      fetchNearestDriverProvider(widget.driverSelectionScreenModel.from, widget.driverSelectionScreenModel.vehicleType),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Select Drivers",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              isViewInMapSelected = !isViewInMapSelected;
              setState(() {});
            },
          ),
        ],
      ),
      body: fetchedDriver.when(
        data: (drivers) {
          if (drivers.isEmpty) {
            return const Center(
              child: ErrorWidgetWithRetry(
                message: "No drivers found",
              ),
            );
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            for (var data in drivers) {
              _markers.add(Marker(
                  markerId: MarkerId(data.id.toString()),
                  position: LatLng(data.latitude ?? 26.4525, data.longitude ?? 87.2718),
                  icon: driverIcon ?? BitmapDescriptor.defaultMarker,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                          title: const Text("Send Ride Request"),
                          content: ListTile(
                            leading: ClipOval(
                              child: Image.network(
                                "https://api.dicebear.com/9.x/pixel-art/png?seed=${data.email ?? "normal"}",
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            subtitle: Text(
                              "${data.distance ?? ""} km away",
                              style: TextStyle(color: Colors.grey[600]), // Grey color for address
                            ),
                            title: Text(
                              data.name ?? "",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0, // Larger font size
                              ),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                _rideRequest(
                                  DataToDriver(
                                    driverId: data.id!,
                                    from: widget.driverSelectionScreenModel.from,
                                    to: widget.driverSelectionScreenModel.to,
                                    price: widget.driverSelectionScreenModel.price,
                                  ),
                                );
                                Navigator.of(context).pop(); // Close the dialog
                              },
                              child: const Text("Send Request"),
                            ),
                          ],
                        );
                      },
                    );
                  }));
            }
            setState(() {});
          });

          if (isViewInMapSelected) {
            return GoogleMap(
              polylines: _polylines,
              markers: _markers,
              onMapCreated: (c) {
                mapController = c;
              },
              zoomControlsEnabled: false,
              initialCameraPosition: CameraPosition(
                target: _initialPosition,
                zoom: 20.0,
              ),
              mapType: MapType.normal,
            );
          }

          return ListView.builder(
            itemCount: drivers.length,
            itemBuilder: (BuildContext context, int index) {
              var driver = drivers[index];
              return buildContainer2(driver);
            },
          );
        },
        error: (error, stackTrace) => const ErrorWidgetWithRetry(
          message: 'Failed to load drivers. Please try again.',
        ),
        loading: () => Column(
          children: List.generate(
            5,
            (index) => const ShimmerLoadingWidget(),
          ),
        ),
      ),
    );
  }

  Widget buildContainer2(DriverModel driver) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        // boxShadow: const [
        //   BoxShadow(
        //     color: Colors.black26,
        //     offset: Offset(0, 2),
        //     blurRadius: 4.0,
        //   ),
        // ],
      ),
      child: Row(
        children: [
          // Driver image
          ClipOval(
            child: Image.network(
              "https://api.dicebear.com/9.x/pixel-art/png?seed=${driver.email ?? "normal"}",
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          kHSpacer12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // Align text to the start
              children: [
                Text(
                  driver.name ?? "",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0, // Larger font size
                  ),
                ),
                const SizedBox(height: 4.0), // Space between name and address
                Text(
                  "${driver.distance ?? ""} km away",
                  style: TextStyle(color: Colors.grey[600]), // Grey color for address
                ),
                // Text(
                //   driver.residentialAddress ?? "",
                //   style: TextStyle(
                //       color: Colors.grey[600]), // Grey color for address
                // ),
              ],
            ),
          ),
          const SizedBox(width: 12.0),
          ElevatedButton(
            onPressed: () {
              _rideRequest(
                DataToDriver(
                  driverId: driver.id!,
                  from: widget.driverSelectionScreenModel.from,
                  to: widget.driverSelectionScreenModel.to,
                  price: widget.driverSelectionScreenModel.price,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: kPrimaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            ),
            child: const Text("Book Now"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }
}

class ErrorWidgetWithRetry extends StatelessWidget {
  final String message;

  const ErrorWidgetWithRetry({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/nodata.png",
            height: 50,
          ),
          Center(
            child: Text(message),
          ),
        ],
      ),
    );
  }
}

class ShimmerLoadingWidget extends StatelessWidget {
  const ShimmerLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 100, height: 16, color: Colors.white),
            const SizedBox(height: 8),
            Container(width: 150, height: 16, color: Colors.white),
            const SizedBox(height: 8),
            Container(width: 50, height: 16, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
