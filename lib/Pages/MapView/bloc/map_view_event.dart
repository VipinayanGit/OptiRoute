part of 'map_view_bloc.dart';

@immutable
sealed class MapViewEvent {}

final class MapViewInitialFetchingEvent extends MapViewEvent{}

final class MapViewFetchCurrentLocationEvent extends MapViewEvent{}

