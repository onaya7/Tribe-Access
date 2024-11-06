import 'package:flutter/material.dart';

class Activity {
  Activity({required this.icon, required this.name, this.selected = false});
  IconData icon;
  String name;
  bool selected;
}
