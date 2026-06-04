part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardEvent {}

final class DashboardInitialEvent extends DashboardEvent{}

final class DashboardNavigatetoMapEvent extends DashboardEvent{}

