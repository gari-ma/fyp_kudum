import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/common/haversine.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/data_to_driver.dart';
import 'package:riders_app/models/geo_place_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/discount_provider.dart';
import 'package:riders_app/screens/booking/polyline_mixin.dart';
import 'package:riders_app/screens/drivers_selection/driver_selection_screen_model.dart';
import 'package:riders_app/screens/drivers_selection/drivers_selection_screen.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/utils/services.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';

class BookingScreen extends ConsumerStatefulWidget {
  static const route = "/booking";
  final VehicleType vehicleType;

  const BookingScreen({
    super.key,
    required this.vehicleType,
  });

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen>
    with PolylineMixin {
  bool isExpanded = false;
  double distance = 0;
  double discount = 0;
  double price = 0;
  double finalPrice = 0;
  final LatLng _initialPosition = const LatLng(26.4525, 87.2718);
  final Set<Marker> _markers = {};
  Marker? fromLocation;
  Marker? toLocation;
  bool fromClicked = true;
  bool isLoading = false;

  late GoogleMapController mapController;
   TextEditingController startAddressController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController destinationAddressController =
      TextEditingController();

  void calculatePriceWithCoupon() async {
    setState(() {
      isLoading = true; // Show progress indicator
    });
// instead of try-catch , it can be used as [.when(loading: , data: , error:) ]
    try {
      var couponCode = discountController.text;
      final fetchCoupon =
          await ref.read(fetchDiscountProvider(couponCode).future);
      String discountType = fetchCoupon.discountType;
      double discountAmount = double.tryParse(fetchCoupon.discountAmount) ?? 0;
      // Calculate discount based on the type
      if (discountType == 'percentage') {
        discount = (price * discountAmount) / 100;
        finalPrice = price - discount;
      } else if (discountType == 'fixed') {
        discount = discountAmount;
        finalPrice = price - discount;
      }

      // Ensure final price doesn't go below zero
      if (finalPrice < 0) {
        finalPrice = 0;
      }

      setState(() {
        price = price;
        discount = discount;
        finalPrice = finalPrice;
      });
    } catch (e) {
      // Handle error (if needed)
      print(e);
    } finally {
      setState(() {
        isLoading = false; // Hide progress indicator
      });
    }
  }

  void _updateMetrics() {
    if (fromLocation != null && toLocation != null) {
      distance = haversineDistance(
        fromLocation!.position.latitude,
        fromLocation!.position.longitude,
        toLocation!.position.latitude,
        toLocation!.position.longitude,
      );
      price = 30 * distance;
      finalPrice = price;
      setState(() {});
    }
  }

  void onLocationTapped(LatLng pos) async {
    //done inside setstate to reflect.

    isExpanded = false;
    setState(() {
      if (fromClicked) {
        fromLocation = Marker(markerId: const MarkerId("from"), position: pos);
        //first removed the located locations then added new mark.
        _markers
          ..removeWhere((m) => m.markerId == const MarkerId("from"))
          ..add(fromLocation!);
      } else {
        toLocation = Marker(markerId: const MarkerId("to"), position: pos);
        _markers
          ..removeWhere((m) => m.markerId == const MarkerId("to"))
          ..add(toLocation!);
      }
      if (fromLocation != null && toLocation != null) {
        getPolyline(fromLocation, toLocation, () {
          setState(() {});
        });
      }
    });
    await getAddressFromLatLng(
        pos, fromClicked, startAddressController, destinationAddressController);
    _updateMetrics();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            onTap: onLocationTapped,
            markers: _markers,
            polylines: Set<Polyline>.of(polylines.values),
            onMapCreated: (c) {
              mapController = c;
            },
            zoomControlsEnabled: false,
            initialCameraPosition: CameraPosition(
              target: _initialPosition,
              zoom: 15.0,
            ),
            mapType: MapType.normal,
          ),
          const Positioned(
            left: 5,
            child: SafeArea(
              child: BackButton(
                color: Colors.white,
                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(kPrimaryColor)),
              ),
            ),
          ),
          metricsComponent(context)
        ],
      ),
    );
  }

  Positioned metricsComponent(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: AnimatedContainer(
        duration: const Duration(seconds: 2),
        curve: Curves.easeInOut,
        width: context.width * 0.95,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(15),
          ),
          border: Border.fromBorderSide(
            BorderSide(
              color: Colors.black,
            ),
          ),
        ),
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // From location field
                Expanded(
                  child: KudumTextField(
                    onTap: () {
                      _updateMetrics();
                      setState(() {
                        fromClicked = true;
                      });
                    },
                    placeholder: "From",
                    controller: startAddressController,
                    enabled: true,
                    // Disable text input
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                ),

                // Expanded(
                //   child: TypeAheadField<GeoFeature>(
                //     suggestionsCallback: (pattern) async {
                //       if (pattern.isNotEmpty) {
                //         GeoFeatureCollection? placesSuggestions =
                //             await qGetPlaces(pattern);
                //         return placesSuggestions?.features ?? [];
                //       }
                //       return [];
                //     },
                //     itemBuilder: (context, GeoFeature suggestion) {
                //       return ListTile(
                //         leading: const Icon(Icons.location_on_outlined),
                //         title: Text(suggestion.text),
                //         subtitle: Text(suggestion.placeName),
                //       );
                //     },
                //     onSelected: (GeoFeature suggestion) async {
                //       setState(() {
                //         fromLocation = Marker(
                //           markerId: const MarkerId("from"),
                //           position: LatLng(
                //               suggestion.center[1], suggestion.center[0]),
                //         );
                //         _markers
                //           ..removeWhere(
                //               (m) => m.markerId == const MarkerId("from"))
                //           ..add(fromLocation!);
                //         startAddressController.text = suggestion.placeName;
                //       });
                //       await getAddressFromLatLng(
                //         LatLng(suggestion.center[1], suggestion.center[0]),
                //         true,
                //         startAddressController,
                //         destinationAddressController,
                //       );
                //       _updateMetrics();
                //     },
                //     builder: (context, controller, focusNode) {
                //       startAddressController = controller;
                //       return TextField(
                //         controller: controller,
                //         onChanged: (value) {},
                //         focusNode: focusNode,
                //         decoration: const InputDecoration(
                //           prefixIcon: Icon(Icons.location_on_outlined),
                //           hintText: "From",
                //           border: OutlineInputBorder(),
                //         ),
                //       );
                //     },
                //   ),
                // ),

                // Swap Icon
                // IconButton(
                //   icon: const Icon(Icons.swap_vert),
                //   onPressed: () {
                //     // Swap the locations and text
                //     setState(() {
                //       // Swap markers
                //       final tempLocation = fromLocation;
                //       fromLocation = toLocation;
                //       toLocation = tempLocation;
                //
                //       // Swap text in controllers
                //       final tempText = startAddressController.text;
                //       startAddressController.text =
                //           destinationAddressController.text;
                //       destinationAddressController.text = tempText;
                //
                //       // Update markers on the map
                //       if (fromLocation != null) {
                //         _markers
                //           ..removeWhere(
                //               (m) => m.markerId == const MarkerId("from"))
                //           ..add(fromLocation!);
                //       }
                //       if (toLocation != null) {
                //         _markers
                //           ..removeWhere(
                //               (m) => m.markerId == const MarkerId("to"))
                //           ..add(toLocation!);
                //       }
                //     });
                //
                //     _updateMetrics();
                //   },
                // ),

                // To location field
                Expanded(
                  child: KudumTextField(
                    onTap: () {
                      _updateMetrics();
                      setState(() {
                        fromClicked = false;
                      });
                    },
                    placeholder: "To",
                    controller: destinationAddressController,
                    enabled: true,
                    // Disable text input
                    prefixIcon: const Icon(Icons.location_on),
                  ),
                ),
              ],
            ),
            // Rest of the code (coupon input, metrics display, etc.)
            AnimatedOpacity(
              opacity: isExpanded ? 1.0 : 0.0,
              duration: const Duration(seconds: 2),
              child: isExpanded ? buildExpandedComponents() : Container(),
            ),
            KudumButton(
              text: isExpanded ? "Find Rides" : "Lock Location",
              type: ButtonType.primary,
              onPressed: () {
                if (isExpanded) {
                  context.push(
                    DriversSelectionScreen.route,
                    extra: DriverSelectionScreenModel(
                      from: fromLocation!.position,
                      to: toLocation!.position,
                      price: finalPrice.toString(),
                      vehicleType: widget.vehicleType,
                    ),
                  );
                  return;
                }

                if (startAddressController.text.trim().isEmpty ||
                    destinationAddressController.text.trim().isEmpty) {
                  context.showSnackBar(
                      "Please select start and end destination to continue");
                  return;
                }

                _updateMetrics();
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

// Helper method for expanded components
  Widget buildExpandedComponents() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: KudumTextField(
                onTap: () {},
                placeholder: "Add Coupon",
                controller: discountController,
                enabled: true,
                prefixIcon: const Icon(
                  Icons.price_change,
                ),
              ),
            ),
            isLoading
                ? const SizedBox(
                    width: 80,
                    height: 40,
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                      ),
                    ),
                  )
                : TextButton(
                    child: const Text("Apply"),
                    onPressed: () {
                      calculatePriceWithCoupon();
                    },
                  ),
          ],
        ),

        // Include distance, price, and discount display here
        Container(
          margin: const EdgeInsets.all(10),
          width: context.width,
          padding: const EdgeInsets.all(16.0),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Distance:   ${distance.toStringAsFixed(2)} KM",
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              kVSpacer10,
              RichText(
                text: TextSpan(children: [
                  const TextSpan(
                    text: 'Price:         ',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(
                    text: '  Rs.${price.toStringAsFixed(2)} ',
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ]),
              ),
              kVSpacer10,
              discount == 0
                  ? Container()
                  : RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(
                            text: 'Discount:   ',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          TextSpan(
                            text: ' - Rs. $discount  ',
                            style: const TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          const TextSpan(
                            text: '(Coupon Applied)',
                            style: kCaption,
                          ),
                        ],
                      ),
                    )
            ],
          ),
        ),

        //arko
        Container(
          margin: const EdgeInsets.all(10),
          width: context.width,
          padding: const EdgeInsets.all(16.0),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Total: ',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87, // For 'Total:'
                      ),
                    ),
                    TextSpan(
                      text: 'Rs. ${finalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryColor, // For the value and 'KM'
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                'All taxes included ',
                style: kCaption, // Use your kCaption style
              ),
            ],
          ),
        ),
      ],
    );
  }
}
