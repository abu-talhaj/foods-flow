import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationFunction {
  static Future<LatLng?> determinePosition() async {
    bool locationEnabled;
    LocationPermission permission;

    //location on kina off asa ta dekhar jonno nisi
    locationEnabled = await Geolocator.isLocationServiceEnabled();
    if (!locationEnabled) {
      throw Exception("Location disabled");
    }

    //permission gula check korsi

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location is denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permanently denied");
    }

    //bortoman ba akhon kar obosthan ber korte nisi
    Position position = await Geolocator.getCurrentPosition();
    return LatLng(position.latitude, position.longitude);
  }

  // latlng dara address ber korte ata nisi
  static Future<String> getAddressFromLatLng(LatLng latLng) async {
    List<Placemark> placemark = await placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
    );
    Placemark place = placemark[0];
    return "${place.street},${place.locality},${place.administrativeArea},${place.country}";
  }
}
