import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<DashboardInitialEvent>(dashboardInitialEvent);
    on<DashboardNavigatetoMapEvent>(dashboardNavigatetoMapEvent);
  }

  FutureOr<void> dashboardInitialEvent(
    DashboardInitialEvent event,
    Emitter<DashboardState> emit,
  ) {
    emit(BluetoothConnectionSuccessState());
  }

  FutureOr<void> dashboardNavigatetoMapEvent(
    DashboardNavigatetoMapEvent event,
    Emitter<DashboardState> emit,
  ) {
    emit(DashboardNavigateToMapState());
  }
}
