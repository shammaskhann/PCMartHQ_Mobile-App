import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:pcmarthq/core/constants/app_theme.dart';

class LocationWidget extends StatefulWidget {
  const LocationWidget({super.key});

  @override
  State<LocationWidget> createState() => _LocationWidgetState();
}

class _LocationWidgetState extends State<LocationWidget> {
  final _geolocator = Geolocator();

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  // }

  Future<Position> checkIsLocationServiceEnabled() async {
    bool isEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }
    }
    return await Geolocator.getCurrentPosition();
  }

  Future<String> getCity() async {
    try {
      Position position = await checkIsLocationServiceEnabled();
      log("Lat:${position.latitude} Lng:${position.longitude}",
          name: "Location Widget getCity() ");

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Extract city and county information
        String city = place.name ?? '';
        String county = place.isoCountryCode ?? '';

        // Format the result
        if (city.isNotEmpty && county.isNotEmpty) {
          return "$city, $county";
        } else if (city.isNotEmpty) {
          return city;
        } else if (county.isNotEmpty) {
          return county;
        } else {
          return "Location not available";
        }
      }

      return "Location not available";
    } catch (err) {
      log("Error: ${err}", name: "Location Widget getCity()");
      return "Error Fetching Location";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
            border: Border.all(color: lightPrimary),
            borderRadius: BorderRadius.circular(15)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_on,
              color: lightPrimary,
            ),
            const SizedBox(
              width: 5,
            ),
            FutureBuilder(
                future: getCity(),
                builder: (context, AsyncSnapshot<String> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Text("Fetching Location...");
                  } else if (snapshot.hasData) {
                    return Text(
                      snapshot.data!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    );
                  } else if (snapshot.hasError) {
                    log("Error: ${snapshot.error}", name: "Location Widget");
                    return Text(snapshot.data ?? "Error Fetching Location");
                  }
                  return Container();
                }),
          ],
        ));
  }
}
