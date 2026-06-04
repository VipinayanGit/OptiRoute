part of 'map_view_bloc.dart';

@immutable
sealed class MapViewState {}

final class MapViewInitial extends MapViewState {}

final class MapViewActionState extends MapViewState {}

final class MapViewInitialFetchSuccessState extends MapViewState{}

final class MapViewInitialFetchFailedState extends MapViewState{}

final class MapViewLoadingState extends MapViewState{}


final class MapViewCurrentLocationFetchedState extends MapViewState {
  final double latitude;
  final double longitude;
  

  MapViewCurrentLocationFetchedState({
    required this.latitude,
    required this.longitude,
    
  });
}

final class MapViewErrorState extends MapViewActionState {
  final String error;

  MapViewErrorState({required this.error});
}
