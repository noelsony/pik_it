import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart';
import 'package:recycleapp1/pages/w_home.dart';

class WDragToGetAddressPage extends StatefulWidget {
  @override
  _WDragToGetAddressPageState createState() => _WDragToGetAddressPageState();
  File seletedImage1;
  WDragToGetAddressPage({required this.seletedImage1});
}

class _WDragToGetAddressPageState extends State<WDragToGetAddressPage> {
  TextEditingController addresscontroller= new TextEditingController();
    late GoogleMapController mapController;
  LatLng _center = LatLng(9.9312, 76.2673); // Default to Kochi
  String _currentAddress = "Move map to get address";

  @override
  void initState() {
    super.initState();
    _getPermissionAndLocation();
  }

  Future<void> _getPermissionAndLocation() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      loc.Location location = loc.Location();
      final currentLocation = await location.getLocation();
      setState(() {
        _center = LatLng(
          currentLocation.latitude!,
          currentLocation.longitude!,
        );
      });
      // Move camera to current location after controller is ready
      mapController.animateCamera(
        CameraUpdate.newLatLngZoom(_center, 16),
      );
    } else {
      // Handle denied case
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Location permission is required.")),
      );
    }
  }

  void _onCameraMove(CameraPosition position) {
    _center = position.target;
  }

  void _onCameraIdle() async {
    List<Placemark> placemarks = await placemarkFromCoordinates(
      _center.latitude,
      _center.longitude,
    );
    if (placemarks.isNotEmpty) {
      final place = placemarks.first;
      setState(() {
        _currentAddress =
            "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
        addresscontroller.text = _currentAddress;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Select Location",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: _center, zoom: 16.0),
            onMapCreated: (controller) {
              mapController = controller;
            },
            onCameraMove: _onCameraMove,
            onCameraIdle: _onCameraIdle,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          Center(child: Icon(Icons.location_on, size: 50, color: Colors.red)),
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(blurRadius: 6, color: Colors.black26)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Location",
                    style: TextStyle(
                      color: const Color.fromARGB(205, 0, 0, 0),
                      fontSize: 16.0,
                    ),
                  ),
                  SizedBox(height: 10.0),
                  TextField(
                    controller: addresscontroller,
                    decoration: InputDecoration(hintText: _currentAddress),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.0),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => WHome(
                                address: _currentAddress,
                                selectedImage: widget.seletedImage1,
                              ),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Set Location",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
