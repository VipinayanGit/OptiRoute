import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:geolocator/geolocator.dart';
import 'package:optiroute/Services/MapRepository/functions.dart';

part 'map_view_event.dart';
part 'map_view_state.dart';

class MapViewBloc extends Bloc<MapViewEvent, MapViewState> {
  MapViewBloc() : super(MapViewInitial()) {
    on<MapViewFetchCurrentLocationEvent>(mapViewFetchCurrentLocationEvent);
  }

  Future<void> mapViewFetchCurrentLocationEvent(
    MapViewFetchCurrentLocationEvent event,
    Emitter<MapViewState> emit,
  ) async {
    try {
      emit(MapViewLoadingState());
      Position currentPosition = await MapFunctions.FetchCurrentPosition();
      emit(
        MapViewCurrentLocationFetchedState(
          latitude: currentPosition.latitude,
          longitude: currentPosition.longitude,
        ),
      );
    } catch (e) {
      emit(MapViewErrorState(error: e.toString()));
    }
  }
}
