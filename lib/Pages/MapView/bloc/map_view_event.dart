part of 'map_view_bloc.dart';

@immutable
sealed class MapViewEvent {}



final class MapViewFetchCurrentLocationEvent extends MapViewEvent {}



final class MapViewSearchDestinationEvent extends MapViewEvent {
  // final double currentLat;
  // final double currentLon;

  final String destination;

  MapViewSearchDestinationEvent({
    required this.destination,
  });
}
