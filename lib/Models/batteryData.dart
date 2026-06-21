class BatteryDataModel {
  
  final double soc;
  final double batteryCapacity;
  final double voltage;
  final double current;
  

  BatteryDataModel({
    required this.soc,
    required this.batteryCapacity,
    required this.voltage,
    required this.current,
    
  });

  factory BatteryDataModel.fromJson(Map<String, dynamic> json) {
    return BatteryDataModel(
      soc: json['soc'].toDouble(),
      batteryCapacity: json['battery_capacity'].toDouble(),
      voltage: json['voltage'].toDouble(),
      current: json['current'].toDouble(),
    );
  }
}