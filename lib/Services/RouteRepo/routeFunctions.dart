import 'package:flutter/material.dart';

class Routefunctions {
  static final double efficiency = 0.15;

  static double getReqEnergy(double distance) {
    return distance * efficiency;
  }

  static bool checkReachability(
    double distance,
    double soc,
    double battercapacity,
  ) 
  {
    double requiredEnergy = getReqEnergy(distance);

    double availableEnergy = getAvailableEnergy(battercapacity, soc);

    if (availableEnergy > requiredEnergy) {
      return true;
    }
    return false;
  }

  static double getAvailableEnergy(double batterycapacity, double soc) {
    return batterycapacity * (soc / 100);
  }

  static double getRemainingRange(double batterycapacity, double soc) {

    double availableEnergy = getAvailableEnergy(batterycapacity, soc);

    return double.parse((availableEnergy/efficiency).toStringAsFixed(1))  ;
  }
}
