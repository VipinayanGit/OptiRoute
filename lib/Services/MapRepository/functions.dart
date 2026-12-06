import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class MapFunctions {
  static Future<LatLng> FetchCurrentPosition() async {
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
    return LatLng(position.latitude, position.longitude);
  }

  static Future<LatLng> getDestination(String destination) async {
    List<Location> locations = await await locationFromAddress(destination);
    if (locations.isEmpty) {
      throw Exception('Location not found');
    }
    return LatLng(locations.first.latitude, locations.first.longitude);
  }

  static Future<List<LatLng>> fetchRoutePoints({
    required LatLng start,
    required LatLng end,
  }) async {
    final apiKey = dotenv.env['OPENSERVICE_MAP_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception("Missing OPENSERVICE_MAP_API_KEY in assets/.env");
    }
    final distance = Distance();
    final straightLineDistance = distance.as(LengthUnit.Kilometer, start, end);
    print("Straight Line Distance: $straightLineDistance km");
    final bool useAlternativeRoutes = straightLineDistance <= 100;
    Map<String, dynamic> requestBody = {
      'coordinates': [
        [start.longitude, start.latitude],
        [end.longitude, end.latitude],
      ],
    };

    if (useAlternativeRoutes) {
      requestBody['alternative_routes'] = {
        'target_count': 3,
        'share_factor': 0.6,
        'weight_factor': 1.4,
      };
    }

    try {
      final response = await http.post(
        Uri.parse(
          'https://api.heigit.org/openrouteservice/v2/directions/driving-car/geojson',
        ),
        headers: {'Authorization': apiKey!, 'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception(
          "Route API error (${response.statusCode}): ${response.body}",
        );
      }

      final data = jsonDecode(response.body);
      print(data['features'].length);

      print(data.keys);

      int bestRouteIndex = 0;
      double shortestDistance =
          data['features'][0]['properties']['summary']['distance'];

      for (int i = 1; i < data['features'].length; i++) {
        double distance =
            data['features'][i]['properties']['summary']['distance'];

        if (distance < shortestDistance) {
          shortestDistance = distance;
          bestRouteIndex = i;
        }
      }
      print("Best Route Index: $bestRouteIndex");
      print("Shortest Distance: ${shortestDistance / 1000} km");
      final coordinates =
          data['features'][bestRouteIndex]['geometry']['coordinates'];

      List<LatLng> routePoints = [];

      for (var point in coordinates) {
        routePoints.add(LatLng(point[1], point[0]));
      }

      return routePoints;
    } catch (e) {
      throw Exception("NETWORK ERROR: $e");
    }
  }

  static double getDistance(List<LatLng> points) {
    final distance = Distance();

    double totalDistance = 0;

    for (int i = 0; i < points.length - 1; i++) {
      totalDistance += distance(points[i], points[i + 1]);
    }

    return double.parse((totalDistance / 1000).toStringAsFixed(1)); // km
  }
}

  // static Future<List<gmap.LatLng>> getRoute(
  //   double currentLat,
  //   double currentLon,

  //   double destinationLat,
  //   double destinationLon,
  // ) async {
  //   final response = await http.post(
  //     Uri.parse('https://api.openrouteservice.org/v2/directions/driving-car'),
  //     headers: {
  //       'Authorization': dotenv.env['OPENSERVICE_MAP_API_KEY']!,
  //       'Content-Type': 'application/json',
  //     },
  //     body: jsonEncode({
  //       'coordinates': [
  //         [currentLon,currentLat ],
  //         [destinationLon, destinationLat],
  //       ],
  //     }),
  //   );
  // if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);

  //     final coordinates =
  //         data['routes'][0]['geometry']['coordinates'] as List;

  //     return coordinates.map((point) {
  //       return gmap.LatLng(
  //         point[1].toDouble(),
  //         point[0].toDouble(),
  //       );
  //     }).toList();
  //   }

  //   throw Exception("Failed to fetch route");
  // }
  // }
  // static Future<void> getDestination ()async{
  //   final apiKey=dotenv.env['OPENSERVICE_MAP_API_KEY'];
  //   final response =await Dio().get(
  //     "https://api.openrouteservice.org/geocode/search",
  //     queryParameters: {
  //       "text":destination
  //     }
  //     options: Options(
  //       headers: apiKey
  //     )
  //   );

  // }

  // static Future<void> getroute(
  //   double currentLat,
  //   double currentLon,

  //   double destinationLat,
  //   double destinationLon,
  // ) async {
  //   print(dotenv.env['GOOGLE_MAPS_API_KEY']);
  //   final PolylinePoints polylinePoints = PolylinePoints(
  //     apiKey: dotenv.env['GOOGLE_MAPS_API_KEY']!,
  //   );
  //   PolylineResult polylineResult = await polylinePoints
        //   .getRouteBetweenCoordinates(
        //   request: PolylineRequest(
        //     origin: PointLatLng(destinationLat, destinationLon),
        //     destination: PointLatLng(currentLat, currentLon),
        //     mode: TravelMode.driving,
        //   ),
        // );
  //   print("Status: ${polylineResult.status}");
  //   print("Error: ${polylineResult.errorMessage}" );
  //   print("Points: ${polylineResult.points.length}" );
  // }

