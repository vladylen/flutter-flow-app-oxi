// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:location/location.dart';

Future<bool> ensureLocationEnabled() async {
  Location location = new Location();
  bool _serviceEnabled;
  PermissionStatus _permissionGranted;

  // 1. Перевіряємо, чи увімкнена служба (GPS тумблер)
  _serviceEnabled = await location.serviceEnabled();
  if (!_serviceEnabled) {
    // Якщо ні - просимо увімкнути (вискочить системне вікно)
    _serviceEnabled = await location.requestService();
    if (!_serviceEnabled) {
      return false; // Користувач відмовився вмикати
    }
  }

  // 2. Перевіряємо дозволи (Permissions)
  _permissionGranted = await location.hasPermission();
  if (_permissionGranted == PermissionStatus.denied) {
    _permissionGranted = await location.requestPermission();
    if (_permissionGranted != PermissionStatus.granted) {
      return false; // Дозвіл не дали
    }
  }

  return true; // Все супер, GPS працює
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
