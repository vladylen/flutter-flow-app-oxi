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

import 'dart:convert';

Future<dynamic> updateJsonPath(
  dynamic json,
  String path,
  String? value,
) async {
  // Якщо json пустий - повертаємо null
  if (json == null) return null;

  // 1. Копіюємо JSON
  dynamic newJson = jsonDecode(jsonEncode(json));

  // 2. ОБРОБКА ШЛЯХУ (Виправлено помилку з $) 🛠️
  // Використовуємо '\$' замість '$', щоб Dart не сварився
  List<String> keys = path
      .replaceAll("['", ".")
      .replaceAll("']", "")
      .split('.')
      .where((key) => key != '\$' && key.isNotEmpty)
      .toList();

  dynamic current = newJson;

  // 3. Проходимо по дереву
  for (int i = 0; i < keys.length - 1; i++) {
    String key = keys[i];
    if (current is Map) {
      if (!current.containsKey(key)) {
        current[key] = {};
      }
      current = current[key];
    } else {
      return newJson;
    }
  }

  String lastKey = keys.last;

  // 4. Логіка конвертації
  if (value == null) {
    if (current is Map) current[lastKey] = null;
  } else {
    String cleanVal = value.trim();
    String lowerVal = cleanVal.toLowerCase();

    if (lowerVal == 'true') {
      current[lastKey] = true;
    } else if (lowerVal == 'false') {
      current[lastKey] = false;
    } else {
      int? iVal = int.tryParse(cleanVal);
      double? dVal = double.tryParse(cleanVal);

      if (iVal != null) {
        current[lastKey] = iVal;
      } else if (dVal != null) {
        current[lastKey] = dVal;
      } else {
        current[lastKey] = value;
      }
    }
  }

  return newJson;
}
