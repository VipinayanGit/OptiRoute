import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:optiroute/Models/batteryData.dart';
import 'package:optiroute/Pages/DashBoard/bloc/dashboard_bloc.dart';

import 'package:optiroute/Pages/MapView/bloc/map_view_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:optiroute/Services/MapRepository/BatteryData/batteryFunctions.dart';
import 'package:optiroute/Services/MapRepository/BatteryData/globalBatterydata.dart';
import 'package:optiroute/Services/MapRepository/dialogueBoxes.dart';
import 'package:optiroute/Services/MapRepository/functions.dart';
import 'package:optiroute/Services/RouteRepo/routeFunctions.dart';

class Mapview extends StatefulWidget {
  const Mapview({super.key});

  @override
  State<Mapview> createState() => _MapviewState();
}

class _MapviewState extends State<Mapview> {
  final MapViewBloc mapViewBloc = MapViewBloc();

  TextEditingController destinationController = TextEditingController();

  MapController mapController = MapController();

  @override
  void initState() {
    mapViewBloc.add(MapViewFetchCurrentLocationEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Map view")),

      body: BlocConsumer<MapViewBloc, MapViewState>(
        bloc: mapViewBloc,
        // listenWhen: (previous, current) => current is MapViewActionState,
        // buildWhen: (previous, current) => current is! MapViewActionState,
        listener: (context, state) {
          // if (state is MapViewDestinationNotFoundState) {
          //   ScaffoldMessenger.of(
          //     context,
          //   ).showSnackBar(SnackBar(content: Text(state.error.toString())));
          // }

          if (state is MapViewDestinationNotFoundState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error.toString())));
            AppDialog.dialog(
              context,
              title: 'Destination Not Found',
              message:
                  'Kindly provide proper destination and double check the spelling',
            );
          }

          if (state is MapViewDestinationNotFoundState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }

          if (state is MapViewCoordinatesState &&
              state.destinationLocation != null) {
            final bounds = LatLngBounds.fromPoints([
              LatLng(
                state.currentLocation.latitude,
                state.currentLocation.longitude,
              ),
              LatLng(
                state.destinationLocation!.latitude,
                state.destinationLocation!.longitude,
              ),
            ]);
            mapController.fitCamera(
              CameraFit.bounds(
                bounds: bounds,
                padding: const EdgeInsets.all(50),
              ),
            );
          }
        },
        builder: (context, state) {
          print("Current State: ${state.runtimeType}");

          switch (state.runtimeType) {
            case MapViewCoordinatesState:
              final coordinates = state as MapViewCoordinatesState;

              final bool reachability = Routefunctions.checkReachability(
                coordinates.distance,
                Globalbattery.battery!.soc,
                Globalbattery.battery!.batteryCapacity,
              );
              final remainingRange = Routefunctions.getRemainingRange(
                Globalbattery.battery!.soc,
                Globalbattery.battery!.batteryCapacity,
              );
              print("reachability = ${reachability}");

              print("isDestinationFound: ${coordinates.isDestinationFound}");

              print(coordinates.currentLocation.latitude);
              print(coordinates.currentLocation.longitude);

              return Scaffold(
                body: Stack(
                  children: [
                    FlutterMap(
                      mapController: mapController,
                      options: MapOptions(
                        initialCenter: LatLng(
                          coordinates.currentLocation.latitude,
                          coordinates.currentLocation.longitude,
                        ), // Madurai
                        initialZoom: 18,
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.optiroute',
                        ),

                        if (coordinates.routePoints.isNotEmpty)
                          PolylineLayer(
                            polylines: [
                              Polyline(
                                points: coordinates.routePoints,
                                strokeWidth: 5,
                                color: Colors.blue,
                              ),
                            ],
                          ),

                        MarkerLayer(
                          markers: [
                            Marker(
                              point: LatLng(
                                coordinates.currentLocation.latitude,
                                coordinates.currentLocation.longitude,
                              ),
                              width: 40,
                              height: 40,
                              child: const Icon(
                                Icons.location_pin,
                                size: 40,
                                color: Colors.blue,
                              ),
                            ),
                            if (coordinates.destinationLocation != null)
                              Marker(
                                point: coordinates.destinationLocation!,
                                width: 40,
                                height: 40,
                                child: const Icon(
                                  Icons.location_pin,
                                  size: 50,
                                  color: Colors.red,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    Positioned(
                      top: 20,
                      left: 15,
                      right: 15,
                      child: Material(
                        elevation: 5,
                        borderRadius: BorderRadius.circular(12),
                        child: TextField(
                          controller: destinationController,
                          decoration: InputDecoration(
                            hintText: 'Enter destination',
                            suffixIcon: IconButton(
                              onPressed: () {
                                mapViewBloc.add(
                                  MapViewSearchDestinationEvent(
                                    destination:
                                        destinationController.text.trim(),
                                  ),
                                );
                              },
                              icon: Icon(Icons.search),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    coordinates.isDestinationFound
                        ? Positioned(
                          left: 20,
                          right: 20,
                          bottom: 30,
                          child: Material(
                            child: Container(
                              width: 300,
                              height: 150,
                              decoration: BoxDecoration(
                                color: reachability ? Colors.green : Colors.red,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Distance :  ",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 20),
                                      Text(
                                        coordinates.distance.toString() + "km",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                        ),
                                      ),
                                      SizedBox(width: 20),
                                    ],
                                  ),

                                  SizedBox(height: 10),
                                  Text(
                                    "Possible Range : ${remainingRange} km",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                 reachability?ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          Colors.white, // Background color
                                      foregroundColor:
                                          Colors.green, // Text color
                                      padding: EdgeInsets.all(5),
                                      textStyle: const TextStyle(
                                        fontSize: 15,
                                    
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          15,
                                        ), // Rounded corners
                                      ),
                                      elevation: 3, // Shadow depth
                                    ),

                                    onPressed: () {
                                      Routefunctions.openGoogleMaps(
                                        coordinates
                                            .destinationLocation!
                                            .latitude,
                                        coordinates
                                            .destinationLocation!
                                            .longitude,
                                      );
                                    },
                                    child:  Text("Start Navigation"),
                                  ):Text("Sorry, you cannot reach the destination",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)
                                ],
                              ),
                            ),
                          ),
                        )
                        : SizedBox(),

                    if (coordinates.isLoading)
                      Container(
                        color: Colors.black.withOpacity(0.2),
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ),
              );

            case MapViewLoadingState:
              return Center(child: CircularProgressIndicator());
            case MapViewErrorState:
              final StateError = state as MapViewErrorState;
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        state.error.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Kindly Refresh the Page or check the internet connection',
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              );
            case MapViewNoInternetState:
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off_outlined, size: 60),
                    SizedBox(height: 10),
                    Text('NO INTERNET CONNECTION'),
                  ],
                ),
              );
          }

          return Center(
            child: Text(" unknown error", style: TextStyle(fontSize: 20)),
          );
        },
      ),
    );
  }
}
