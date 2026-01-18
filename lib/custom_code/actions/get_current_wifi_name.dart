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

import 'package:network_info_plus/network_info_plus.dart';
import 'dart:io'; // Для перевірки платформи

Future<String?> getCurrentWifiName() async {
  final info = NetworkInfo();

  try {
    // Отримуємо назву Wi-Fi
    var wifiName = await info.getWifiName();

    // На Android назва часто приходить в лапках "MyWiFi", прибираємо їх
    if (wifiName != null &&
        wifiName.startsWith('"') &&
        wifiName.endsWith('"')) {
      wifiName = wifiName.substring(1, wifiName.length - 1);
    }

    // Якщо отримали <unknown ssid> (це буває на Android без геолокації), повертаємо null
    if (wifiName == '<unknown ssid>') {
      return null;
    }

    return wifiName;
  } catch (e) {
    return null;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
