part of 'map_view_bloc.dart';

@immutable
sealed class MapViewState {}

final class MapViewInitial extends MapViewState {}

final class MapViewActionState extends MapViewState {}

final class MapViewLoadingState extends MapViewState {}

final class MapViewCoordinatesState extends MapViewActionState {
  final LatLng currentLocation;
  final LatLng? destinationLocation;
  final List<LatLng> routePoints;
  final bool isLoading;
  final double distance;
  final bool isDestinationFound;



  MapViewCoordinatesState({
    required this.currentLocation,
    this.destinationLocation,
    this.routePoints=const [],
    this.isLoading=false,
    this.distance=0,
    this.isDestinationFound=false,
    
    
  
  });
}


final class MapViewDestinationNotFoundState extends MapViewActionState {
  final String error;

  MapViewDestinationNotFoundState({required this.error});
}



final class MapViewNoInternetState extends MapViewState{}

final class MapViewErrorState extends MapViewActionState {
  final String error;

  MapViewErrorState({required this.error});
}
