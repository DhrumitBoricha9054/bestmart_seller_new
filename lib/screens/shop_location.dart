import 'dart:async';
import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/shop_address_update.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class ShopLocation extends StatefulWidget {
  final String? shopName;
  final String? shopNo;
  final String? shopAddress;
  final double? latitude;
  final double? longitude;

  const ShopLocation({
    super.key,
    this.shopName,
    this.shopNo,
    this.shopAddress,
    this.latitude,
    this.longitude,
  });

  @override
  State<ShopLocation> createState() => _ShopLocationState();
}

class _ShopLocationState extends State<ShopLocation> {
  final Completer<GoogleMapController> _controller = Completer();
  final TextEditingController _searchController = TextEditingController();
  List<String> _searchResults = [];

  static const LatLng _center = LatLng(37.42796133580664, -122.085749655962);
  MapType _currentMapType = MapType.normal;
  final Set<Marker> _markers = {};
  LatLng _lastMapPosition = _center;
  String _currentAddress = "Fetching address...";
  String _mainArea = "Fetching area...";
  bool _isSelectingAddress = false;
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: _center,
    zoom: 16,
  );
  final String _googleApiKey = "AIzaSyBf6vMEhVYKsZ0K20FK-n8JLQFsI-X_xFc";

  @override
  void initState() {
    super.initState();
    _initializeWithShopData();
    _searchController.addListener(_onSearchChanged);

    print(widget.shopNo);
    print(widget.shopNo);
    print(widget.shopNo);
    print(widget.shopNo);
    print(widget.shopNo);
    print(widget.shopNo);
  }

  void _initializeWithShopData() {
    if (widget.latitude != null &&
        widget.longitude != null &&
        widget.latitude != 0.0 &&
        widget.longitude != 0.0) {
      _useCoordinates();
    } else if (widget.shopAddress != null && widget.shopAddress!.isNotEmpty) {
      _geocodeShopAddress();
    } else {
      _initLocation();
    }
  }

  Future<void> _useCoordinates() async {
    try {
      setState(() {
        _currentAddress = "Loading address...";
        _mainArea = "Loading...";
      });
      final target = LatLng(widget.latitude!, widget.longitude!);
      _lastMapPosition = target;
      _setMarker(target);
      _getAddressFromLatLng(target);
      if (_controller.isCompleted) {
        final GoogleMapController controller = await _controller.future;
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: target, zoom: 16),
          ),
        );
      }
    } catch (e) {
      debugPrint("Error using coordinates: $e");
      _initLocation();
    }
  }

  Future<void> _geocodeShopAddress() async {
    try {
      setState(() {
        _currentAddress = "Loading address...";
        _mainArea = "Loading...";
      });

      List<Location> locations = await locationFromAddress(widget.shopAddress!);
      if (locations.isNotEmpty) {
        final target = LatLng(locations[0].latitude, locations[0].longitude);
        _lastMapPosition = target;
        _setMarker(target);
        _getAddressFromLatLng(target);
        if (_controller.isCompleted) {
          final GoogleMapController controller = await _controller.future;
          controller.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: target, zoom: 16),
            ),
          );
        }
      } else {
        _initLocation();
      }
    } catch (e) {
      debugPrint("Error geocoding shop address: $e");
      _initLocation();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onMapCreated(GoogleMapController controller) {
    _controller.complete(controller);
    if (widget.latitude != null &&
        widget.longitude != null &&
        widget.latitude != 0.0 &&
        widget.longitude != 0.0) {
      _useCoordinates();
    } else if (widget.shopAddress != null && widget.shopAddress!.isNotEmpty) {
      _geocodeShopAddress();
    } else {
      _setMarker(_center);
      _getAddressFromLatLng(_center);
    }
  }

  void _setMarker(LatLng position) {
    setState(() {
      _markers.clear();
      _markers.add(
        Marker(
          markerId: const MarkerId("selected-location"),
          position: position,
          infoWindow: InfoWindow(
            title: widget.shopName ?? "Shop Location",
            snippet: widget.shopAddress ?? "Selected Location",
          ),
        ),
      );
    });
  }

  void _onCameraMove(CameraPosition position) {
    _lastMapPosition = position.target;
    _setMarker(_lastMapPosition);
  }

  void _onCameraIdle() {
    _getAddressFromLatLng(_lastMapPosition);
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        setState(() {
          _mainArea = place.subLocality?.isNotEmpty == true
              ? place.subLocality!
              : (place.locality ?? "Unknown Area");

          _currentAddress =
              "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
        });
      }
    } catch (e) {
      setState(() {
        _currentAddress = "Unable to fetch address";
        _mainArea = "Unknown Area";
      });
    }
  }

  Future<void> _initLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _currentAddress = "Location service disabled";
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _currentAddress = "Location permission denied";
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _currentAddress = "Location permanently denied";
      });
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    LatLng currentLatLng = LatLng(position.latitude, position.longitude);

    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: currentLatLng, zoom: 16),
      ),
    );

    _setMarker(currentLatLng);
    _getAddressFromLatLng(currentLatLng);
  }

  Future<List<String>> _getPlaceSuggestions(String input) async {
    final String url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&types=geocode&key=$_googleApiKey";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final predictions = data['predictions'] as List;
      return predictions.map((p) => p['description'] as String).toList();
    } else {
      return [];
    }
  }

  void _onSearchChanged() async {
    if (_isSelectingAddress) return;
    String query = _searchController.text;
    if (query.isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    final results = await _getPlaceSuggestions(query);
    setState(() => _searchResults = results);
  }

  Future<void> _selectSearchResult(String address) async {
    _isSelectingAddress = true;
    FocusScope.of(context).unfocus();
    setState(() {
      _searchController.text = address;
      _searchResults = [];
    });

    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        final target = LatLng(locations[0].latitude, locations[0].longitude);
        final GoogleMapController controller = await _controller.future;
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: target, zoom: 16),
          ),
        );
        _setMarker(target);
        _getAddressFromLatLng(target);
      }
    } catch (e) {
      print("Search select error: $e");
    }

    _isSelectingAddress = false;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        setState(() => _searchResults = []);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: MyAppBar(context: context, title: "Shop Location").show(),
        body: Stack(
          children: [
            GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: _kGooglePlex,
              mapType: _currentMapType,
              markers: _markers,
              onCameraMove: _onCameraMove,
              onCameraIdle: _onCameraIdle,
              zoomControlsEnabled: false,
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
            ),
            Positioned(
              top: 35,
              left: 15,
              right: 15,
              child: Column(
                children: [
                  Container(
                    height: 42,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.white,
                      border: Border.all(
                          color: MyTheme.app_accent_color, width: 0.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.08),
                          blurRadius: 20,
                          spreadRadius: 0.0,
                          offset: const Offset(0.0, 10.0),
                        )
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(
                        fontSize: 13.0,
                        color: MyTheme.dark_grey,
                      ),
                      decoration: InputDecoration(
                        hintText: "Search location",
                        hintStyle: TextStyle(
                          fontSize: 13.0,
                          color: MyTheme.textfield_grey,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Icon(
                            Icons.search,
                            color: MyTheme.dark_grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_searchResults.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                            spreadRadius: 0,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: _searchResults.length,
                          separatorBuilder: (context, index) => Container(
                            height: 1,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            color: Colors.grey.withOpacity(0.1),
                          ),
                          itemBuilder: (context, index) {
                            return Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () =>
                                    _selectSearchResult(_searchResults[index]),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 16,
                                  ),
                                  child: Text(
                                    _searchResults[index],
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey.shade800,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (_searchResults.isEmpty)
              Positioned(
                top: 90,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: MyTheme.app_accent_color,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withAlpha(150),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Text(
                      "Move the map to\nadjust your location",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              bottom: 20,
              right: 15,
              left: 15,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        _initLocation();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withAlpha(150),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Image.asset(
                          "assets/icon/ic_location_info.png",
                          height: 30,
                          color: MyTheme.app_accent_color,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withAlpha(150),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.shopName != null &&
                            widget.shopName!.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: MyTheme.app_accent_color.withAlpha(20),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              widget.shopName!,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: MyTheme.app_accent_color,
                              ),
                            ),
                          ),
                        if (widget.shopName != null &&
                            widget.shopName!.isNotEmpty)
                          const SizedBox(height: 8),
                        Text(
                          _mainArea,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _currentAddress,
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          height: 45,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: MyTheme.textfield_grey, width: 1),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyTheme.app_accent_color,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: const Text(
                              "Confirm & Continue",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onPressed: () {
                              print("Confirmed Address: $_currentAddress");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ShopAddressUpdate(
                                    businessName: widget.shopName.toString(),
                                    shopNo: widget.shopNo.toString(),
                                    address: _currentAddress,
                                    lat: _lastMapPosition.latitude.toString(),
                                    long: _lastMapPosition.longitude.toString(),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
