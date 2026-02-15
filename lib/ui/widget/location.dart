import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';

import '../../core/color_manager.dart';
import '../../model/doctor.dart';

class Location extends StatelessWidget {
  final String address;
  final Doctor doctor;

  const Location({super.key, required this.address, required this.doctor});

  Future<LatLng> _location() async {
    try {
      final places = await locationFromAddress("Al Mesallah Sharq, Al Attarin, Alexandria Governorate 5372053");

      if (places.isNotEmpty) {
        return LatLng(places.first.latitude, places.first.longitude);
      }
    } catch (e) {
      debugPrint('Geocoding failed: $e');
    }

    return LatLng(31.2001, 29.9187);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Practice location',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 8),
          Text.rich(
            TextSpan(
              text: 'Address: ',
              style: TextStyle(fontSize: 16, color: ColorManager.textColor),
              children: [
                TextSpan(
                  text: doctor.address,
                  style: TextStyle(color: ColorManager.primaryColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Expanded(
            child: FutureBuilder(
              future: _location(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final location = snapshot.data!;
                return FlutterMap(
                  options: MapOptions(center: location, zoom: 14),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=9jqXGaiGA1ZXo9B77HlC',
                      maxZoom: 50,
                      userAgentPackageName: 'com.example.maps',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: location,
                          width: 40,
                          height: 40,
                          builder: (_) => const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
