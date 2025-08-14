import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart';
import 'package:recycleapp1/pages/home.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  TextEditingController addresscontroller= new TextEditingController();
    late GoogleMapController mapController;
  LatLng _center = LatLng(9.9312, 76.2673); // Default to Kochi
  String _currentAddress = "Move map to get address";
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _getPermissionAndLocation();
     _loadTrashLocations();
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

  Future<void> _loadTrashLocations() async {
    final firestore = FirebaseFirestore.instance;
    final snapshot = await firestore.collection('Trash').get();

    for (var doc in snapshot.docs) {
      String? address = doc['Address'];
      if (address != null && address.isNotEmpty) {
        try {
          List<Location> locations = await locationFromAddress(address);
          if (locations.isNotEmpty) {
            Location loc = locations.first;
            LatLng position = LatLng(loc.latitude, loc.longitude);

            Marker marker = Marker(
              markerId: MarkerId(doc.id),
              position: position,
              infoWindow: InfoWindow(title: 'Trash Spot', snippet: address),
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
            );

            setState(() {
              _markers.add(marker);
            });
          }
        } catch (e) {
          print('Error geocoding address $address: $e');
        }
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Near You",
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
            markers: _markers,
          ),
          
        ],
      ),
    );
  }
}
