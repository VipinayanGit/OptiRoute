part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardState {}

abstract class DashBoardActionState extends DashboardState{}

final class DashboardInitial extends DashboardState {}

final class BluetoothConnectionSuccessState extends DashboardState{}

final class BluetoothConnectionFailureState extends DashboardState{}

final class DashboardNavigateToMapState extends DashBoardActionState{}

