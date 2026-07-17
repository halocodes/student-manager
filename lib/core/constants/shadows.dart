import 'package:flutter/material.dart';

class AppShadow {
  AppShadow._();

  static List<BoxShadow> small = [
    BoxShadow(
      blurRadius: 8,
      spreadRadius: 0,
      offset: Offset(0, 2),
      color: Colors.black12,
    )
  ];

  static List<BoxShadow> medium = [
    BoxShadow(
      blurRadius: 14,
      spreadRadius: 0,
      offset: Offset(0, 4),
      color: Colors.black12,
    )
  ];
}