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

Future<dynamic> prepareCustomerJson(
  dynamic oldJson,
  String? title,
  String? phone,
  String? country,
  String? city,
  String? address,
) async {
  // 1. Якщо вхідний JSON пустий, повертаємо пустий об'єкт
  if (oldJson == null) {
    return {};
  }

  // 2. Створюємо копію даних
  // Використовуємо jsonDecode(jsonEncode(...)) для безпечної глибокої копії
  Map<String, dynamic> data = jsonDecode(jsonEncode(oldJson));

  // 3. Підміняємо поля, тільки якщо вони передані (не null)
  // trim() прибирає зайві пробіли, якщо вони є
  if (title != null) data['title'] = title.trim();
  if (phone != null) data['phone'] = phone.trim();
  if (country != null) data['country'] = country.trim();
  if (city != null) data['city'] = city.trim();
  if (address != null) data['address'] = address.trim();

  // 4. Повертаємо готовий JSON
  return data;
}
