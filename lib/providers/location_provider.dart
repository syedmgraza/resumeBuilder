import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

final locationStreamProvider = StreamProvider.autoDispose<Position>((ref) async* {
  // 1. Check/Request Permissions FIRST
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw 'Location services are disabled.';
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw 'Location permissions are denied';
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw 'Location permissions are permanently denied.';
  }

  // 2. If permissions passed, yield the stream
  const settings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 5, // update every 5 meters
  );

  // 'yield*' forwards the events from the Geolocator stream to the Provider
  yield* Geolocator.getPositionStream(locationSettings: settings);
});