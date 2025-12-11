import 'dart:async';
import 'package:flutter/foundation.dart'; // For debugPrint
import 'package:geolocator/geolocator.dart';

class GeolocatorService {
  StreamSubscription<Position>? _positionSubscription;

  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Check if GPS is on
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled. Please turn on GPS.');
    }

    // 2. Check Permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }


  Stream<Position> getPositionStream({int distanceFilter = 10}) {
    // Standard settings for both Android & iOS
    final LocationSettings settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: distanceFilter,
    );

    return Geolocator.getPositionStream(locationSettings: settings);
  }

  void startListening(
      void Function(Position) onData, {
        Function(Object)? onError,
      }) {
    // Prevent duplicate listeners
    stopListening();

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionSubscription =
        Geolocator.getPositionStream(locationSettings: settings).listen(
          onData,
          onError: (error) {
            debugPrint("Location Stream Error: $error");
            if (onError != null) onError(error);
          },
        );
  }

  void stopListening() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
  }
}