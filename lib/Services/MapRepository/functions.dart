import 'package:geolocator/geolocator.dart';

class MapFunctions {
  static Future<Position> FetchCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception("Location services are disabled");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location Service Denied");
    }

    Position position = await Geolocator.getCurrentPosition();
    return position;
  }
}
