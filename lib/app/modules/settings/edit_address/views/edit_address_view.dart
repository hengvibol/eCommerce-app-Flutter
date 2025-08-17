import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class EditAddressView extends StatefulWidget {
  final LatLng initialPosition;
  final String initialAddress;

  const EditAddressView({
    Key? key,
    required this.initialPosition,
    required this.initialAddress,
  }) : super(key: key);

  @override
  State<EditAddressView> createState() => _EditAddressViewState();
}

class _EditAddressViewState extends State<EditAddressView> {
  final TextEditingController addressController = TextEditingController();
  late GoogleMapController mapController;

  late LatLng _currentPosition;
  String _currentAddress = '';

  @override
  void initState() {
    super.initState();
    // Set initial values from the widget
    _currentPosition = widget.initialPosition;
    _currentAddress = widget.initialAddress;
    addressController.text = widget.initialAddress;
  }

  Future<void> _updateAddressFromMap(LatLng newPosition) async {
    try {
      // Update the current position
      setState(() {
        _currentPosition = newPosition;
      });

      // Fetch address from new coordinates
      List<Placemark> placemarks =
      await placemarkFromCoordinates(newPosition.latitude, newPosition.longitude);
      Placemark place = placemarks[0];

      setState(() {
        _currentAddress =
        "${place.street}, ${place.subLocality}, ${place.locality}, ${place.country}, ${place.postalCode}";
        addressController.text = _currentAddress;
      });
    } catch (e) {
      //mounted
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to get address: $e')),
        );
      }

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Address'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt),
            onPressed: () {
              // Save the updated address
              Navigator.pop(
                context,
                {'position': _currentPosition, 'address': _currentAddress},
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Google Map
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _currentPosition,
                    zoom: 15,
                  ),
                  onMapCreated: (controller) {
                    mapController = controller;
                  },
                  onCameraMove: (position) {
                    // Update address as the user moves the map
                    _updateAddressFromMap(position.target);
                  },
                  markers: {
                    Marker(
                      markerId: const MarkerId('current_location'),
                      position: _currentPosition,
                      draggable: true,
                      onDragEnd: (newPosition) {
                        _updateAddressFromMap(newPosition);
                      },
                    ),
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                ),
                const Center(
                  child: Icon(Icons.location_pin, size: 40, color: Colors.pink),
                ),
              ],
            ),
          ),

          // Address Input Field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextFormField(
              controller: addressController,
              decoration: InputDecoration(
                hintText: 'Enter your address',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    addressController.clear();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // "Use My Current Location" Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextButton(
              onPressed: () async {
                try {
                  final position = await Geolocator.getCurrentPosition(
                      locationSettings: LocationSettings(accuracy: LocationAccuracy.high)
                  );
                  LatLng newLocation = LatLng(position.latitude, position.longitude);
                  _updateAddressFromMap(newLocation);
                  mapController.animateCamera(CameraUpdate.newLatLng(newLocation));
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to get current location: $e')),
                  );
                }
              },
              child: const Text(
                'Use My Current Location',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
