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

import 'package:esp_smartconfig/esp_smartconfig.dart';
import 'package:flutter_multicast_lock/flutter_multicast_lock.dart'; // Ваш плагін
import 'dart:async';

Future<String> runSmartConfig(
  String ssid,
  String password,
) async {
  final provisioner = Provisioner.espTouch();
  final completer = Completer<String>();

  // Ініціалізація вашого плагіна
  final flutterMulticastLock = FlutterMulticastLock();

  final subscription = provisioner.listen((response) {
    if (!completer.isCompleted) {
      completer.complete("Success: ${response.ipAddressText}");
    }
  });

  try {
    // 1. ВМИКАЄМО MULTICAST LOCK
    // Використовуємо правильний метод з вашого прикладу.
    // Це дозволяє телефону почути відповідь від ESP.
    await flutterMulticastLock.acquireMulticastLock();

    // 2. ЗАПУСКАЄМО SMARTCONFIG
    // Використовуємо "нульовий" BSSID для емуляції Broadcast (для Mesh-мереж)
    const String wildcardBssid = "00:00:00:00:00:00";

    await provisioner.start(ProvisioningRequest.fromStrings(
      ssid: ssid,
      bssid: wildcardBssid,
      password: password,
    ));

    // Чекаємо результат 90 секунд
    final result = await completer.future.timeout(
      const Duration(seconds: 90),
      onTimeout: () => "Error: Timeout (Device not found)",
    );

    return result;
  } catch (e) {
    return "Error: $e";
  } finally {
    // 3. ПРИБИРАЄМО ЗА СОБОЮ
    provisioner.stop();
    // Вимикаємо lock правильним методом
    await flutterMulticastLock.releaseMulticastLock();
  }
}
