import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:optiroute/Pages/DashBoard/bloc/dashboard_bloc.dart';
import 'package:optiroute/Pages/MapView/UI/mapview.dart';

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
          switch (state.runtimeType) {
            case BluetoothConnectionSuccessState:
              return Scaffold(
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text("EV ID : "),
                          SizedBox(width: 20),
                          Text("ID"),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Text("Charge : "),
                          SizedBox(width: 20),
                          Text("Charge"),
                        ],
                      ),

                      ElevatedButton(
                        onPressed: () {
                          dashboardBloc.add(DashboardNavigatetoMapEvent());
                        },
                        child: Text('Open Map'),
                      ),
                    ],
                  ),
                ),
              );
            case BluetoothConnectionFailureState:
              return Center(child: Text('Connection Failure'));
          }
          return Center(child: Text('Nothing'));
        },
      ),
    );
  }
}
