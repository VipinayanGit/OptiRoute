import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:optiroute/Pages/MapView/bloc/map_view_bloc.dart';

class Mapview extends StatefulWidget {
  const Mapview({super.key});

  @override
  State<Mapview> createState() => _MapviewState();
}

class _MapviewState extends State<Mapview> {
  MapViewBloc mapViewBloc = MapViewBloc();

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
        listenWhen: (previous, current) => current is MapViewActionState,
        buildWhen: (previous, current) => current is! MapViewActionState,
        listener: (context, state) {},
        builder: (context, state) {
          switch (state.runtimeType) {
            case MapViewLoadingState:
              return Center(child: CircularProgressIndicator());

            case MapViewErrorState:
              final errorstate = state as MapViewErrorState;
              return Center(
                child: Text(errorstate.error, style: TextStyle(fontSize: 25)),
              );
            case MapViewCurrentLocationFetchedState:
              final CurrentLocation =
                  state as MapViewCurrentLocationFetchedState;
              return Scaffold(
                body: Stack(
                  children: [
                    GoogleMap(
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      initialCameraPosition: CameraPosition(
                        target: LatLng(
                          CurrentLocation.latitude,
                          CurrentLocation.longitude,
                        ),
                        zoom: 15,
                      ),
                    ),

                    Positioned(
                      top: 10,
                      left: 10,
                      right: 10,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Enter the destination",
                          fillColor: Colors.white,
                          filled: true,
                          suffixIcon: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.search),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
          }

          return Center(
            child: Text("Complete Error", style: TextStyle(fontSize: 20)),
          );
        },
      ),
    );
  }
}
