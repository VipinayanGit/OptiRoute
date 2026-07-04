import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:optiroute/Models/batteryData.dart';

import 'package:optiroute/Services/MapRepository/BatteryData/batteryFunctions.dart';
import 'package:optiroute/Services/MapRepository/BatteryData/globalBatterydata.dart';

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
  ) async {
    print('Event reached Bloc');
    final BatteryDataModel response = await BatteryFunctions.fetchBatteryData();
    if (response != null) {
      print("battery data fetched successfully");
      Globalbattery.battery = response;
      print(Globalbattery.battery!.soc);
     
      emit(BluetoothConnectionSuccessState(data: response));
    } else {
      emit(BluetoothConnectionFailureState());
    }
  }

  FutureOr<void> dashboardNavigatetoMapEvent(
    DashboardNavigatetoMapEvent event,
    Emitter<DashboardState> emit,
  ) {
    emit(DashboardNavigateToMapState());
  }
}
