import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:optiroute/Pages/DashBoard/UI/models/BatteryModel.dart';

import 'package:optiroute/Pages/DashBoard/bloc/dashboard_bloc.dart';
import 'package:optiroute/Pages/MapView/UI/mapview.dart';
import 'package:progress_indicator/progress_indicator.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  DashboardBloc dashboardBloc = DashboardBloc();

  @override
  void initState() {
    dashboardBloc.add(DashboardInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Opti-Route"), backgroundColor: Colors.green),
      body: BlocConsumer<DashboardBloc, DashboardState>(
        bloc: dashboardBloc,
        listenWhen: (previous, current) => current is DashBoardActionState,
        buildWhen: (previous, current) => current is! DashBoardActionState,
        listener: (context, state) {
          if (state is DashboardNavigateToMapState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Mapview()),
            );
          }
        },
        builder: (context, state) {
          print(state.runtimeType);
          switch (state.runtimeType) {
            case BluetoothConnectionSuccessState:
              final batterydata = state as BluetoothConnectionSuccessState;

              return Scaffold(  
                body: Center(
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  
                    children: [
                            Container(
                          padding: EdgeInsets.all(0),
                         
                              width: 500,
                              height: 250,
                              child: CircularProgress(
                                percentage: batterydata.data.soc,
                                color: Colors.green,
                                backColor: Colors.green.shade200,
                                showPercentage: true,
                                 
                              ),
                            ),
                     
                    
                      Text("Battery Capacity: ${batterydata.data.batteryCapacity} kw",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                      Text("Voltage: ${batterydata.data.voltage} v",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                      Text("Current: ${batterydata.data.current} A",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                                          

                  
                  
                      ElevatedButton(
                        onPressed: () {
                          dashboardBloc.add(DashboardNavigatetoMapEvent());
                        },
                        
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 30,
                          ),
                          textStyle: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            
                          ),
                        
                        ),
                        child: Text('Open Map',style: TextStyle(color: Colors.white),),
                      ),
                    ],
                  ),
                ),
              );
            case BluetoothConnectionFailureState:
              return Center(child: Text('Connection Failure'));
          }
          return Center(child: Text('Server is off'));
        },
      ),
    );
  }
}
