import 'dart:async';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmap;
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart';
import 'package:meta/meta.dart';
import 'package:geolocator/geolocator.dart';
import 'package:optiroute/Models/batteryData.dart';
import 'package:optiroute/Pages/DashBoard/bloc/dashboard_bloc.dart';

import 'package:optiroute/Services/MapRepository/functions.dart';

part 'map_view_event.dart';
part 'map_view_state.dart';

class MapViewBloc extends Bloc<MapViewEvent, MapViewState> {

   
  MapViewBloc() : super(MapViewInitial()) {
    print("MapViewBloc created");
    on<MapViewFetchCurrentLocationEvent>(mapViewFetchCurrentLocationEvent);

    on<MapViewSearchDestinationEvent>(mapViewSearchDestinationEvent);
   
   
  }

  Future<void> mapViewFetchCurrentLocationEvent(
    MapViewFetchCurrentLocationEvent event,
    Emitter<MapViewState> emit,
  ) async {
    emit(MapViewLoadingState());
    try {
      LatLng currentLocation = await MapFunctions.FetchCurrentPosition();
     
      emit(MapViewCoordinatesState(currentLocation: currentLocation));
    } catch (e) {
      emit(MapViewErrorState(error: e.toString()));
    }
  }

  Future<void> mapViewSearchDestinationEvent(
    MapViewSearchDestinationEvent event,
    Emitter<MapViewState> emit,
  ) async {
    print("Event Reached Bloc");
     final current = state as MapViewCoordinatesState;
   
     final connectivityCheck= await Connectivity().checkConnectivity();

     emit(MapViewCoordinatesState(currentLocation: current.currentLocation,isLoading: true));
    try {
     
      final destination = event.destination;
      final LatLng destinationCoordinates = await MapFunctions.getDestination(
        destination,
      );
      final List<LatLng> routePoints = await MapFunctions.fetchRoutePoints(
        start: current.currentLocation,
        end: destinationCoordinates,
      );
      final distance = MapFunctions.getDistance(routePoints);
      print("Distance: $distance km");
      print(current.currentLocation.toString());
      print(destinationCoordinates.toString());
      print("Route points count: ${routePoints.length}");
      emit(
        MapViewCoordinatesState(
          currentLocation: current.currentLocation,
          destinationLocation: destinationCoordinates,
          routePoints: routePoints,
          isLoading: false,
          distance: distance,
          isDestinationFound: true
        ),
      );
      
    }on PlatformException catch (e) {
  if (e.code == "IO_ERROR") {
    emit(MapViewNoInternetState());
  } else {
    emit(MapViewDestinationNotFoundState(error: e.toString()));
  }
}
    catch (e) {
       print("ERROR TYPE: ${e.runtimeType}");
  print("ERROR: $e");


  emit(MapViewDestinationNotFoundState(error: e.toString()));
    }
  }


}
