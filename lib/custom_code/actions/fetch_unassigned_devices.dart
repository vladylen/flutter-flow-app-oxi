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

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<DeviceDetailStruct>> fetchUnassignedDevices(
  String authToken,
  String baseUrl,
) async {
  final List<DeviceDetailStruct> allDevices = [];
  const String nullUuid = "13814000-1dd2-11b2-8080-808080808080";

  if (baseUrl.isEmpty || authToken.isEmpty) {
    return [];
  }

  // --- ЗМІННІ ДЛЯ ЦИКЛУ ---
  int page = 0;
  int pageSize = 500; // Можна брати по 500-1000 за раз
  bool hasNextPage = true;

  // Запобіжник: щоб не зависнути навічно, якщо девайсів мільйон, поставимо ліміт (наприклад, 50 сторінок)
  int safetyCounter = 0;
  int maxPages = 50;

  try {
    // 🔥 ГОЛОВНИЙ ЦИКЛ 🔥
    while (hasNextPage && safetyCounter < maxPages) {
      // Динамічний URL: зверніть увагу на змінну $page
      final url = Uri.parse(
          '$baseUrl/api/tenant/devices?pageSize=$pageSize&page=$page');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-Authorization': 'Bearer $authToken',
        },
      );

      if (response.statusCode == 200) {
        // Декодуємо UTF-8
        final decodedResponse = jsonDecode(utf8.decode(response.bodyBytes));

        List<dynamic> rawDevices = [];

        // ThingsBoard повертає структуру: { "data": [...], "hasNext": true, ... }
        if (decodedResponse is Map) {
          if (decodedResponse.containsKey('data')) {
            rawDevices = decodedResponse['data'];
          }

          // --- ПЕРЕВІРКА: ЧИ Є НАСТУПНА СТОРІНКА? ---
          // Якщо поле hasNext є, беремо його. Якщо немає, ставимо false.
          hasNextPage = decodedResponse['hasNext'] ?? false;
        } else if (decodedResponse is List) {
          // Якщо раптом прийшов просто список (рідко, але буває)
          rawDevices = decodedResponse;
          hasNextPage = false; // Списком приходить зазвичай все одразу
        }

        // --- ПАРСИНГ (той самий код) ---
        for (var d in rawDevices) {
          try {
            bool isUnassigned = false;
            var custIdObj = d['customerId'];

            if (custIdObj == null) {
              isUnassigned = true;
            } else if (custIdObj is Map) {
              String cId = custIdObj['id']?.toString() ?? '';
              if (cId == nullUuid) isUnassigned = true;
            }

            if (!isUnassigned) continue;

            String safeName = d['name']?.toString() ?? 'Unnamed';
            String safeType = d['type']?.toString() ?? 'default';

            String? safeLabel = d['label']?.toString();
            if (safeLabel != null && safeLabel.isEmpty) safeLabel = null;

            String safeOwner = "Склад (Вільні)";

            int safeCreatedTime = 0;
            if (d['createdTime'] != null) {
              safeCreatedTime = int.tryParse(d['createdTime'].toString()) ?? 0;
            }

            bool safeActive = d['active'] ?? false;
            int safeVersion = d['version'] is int ? d['version'] : 0;

            var rawIdObject = d['id'];
            String innerIdVal = (rawIdObject is Map)
                ? rawIdObject['id'].toString()
                : rawIdObject.toString();
            String innerTypeVal = (rawIdObject is Map)
                ? (rawIdObject['entityType']?.toString() ?? "DEVICE")
                : "DEVICE";

            final idObject =
                createIdStruct(id: innerIdVal, entityType: innerTypeVal);

            final newDevice = createDeviceDetailStruct(
              name: safeName,
              type: safeType,
              active: safeActive,
              createdTime: safeCreatedTime,
              version: safeVersion,
              label: safeLabel,
              ownerName: safeOwner,
              id: idObject,
            );

            allDevices.add(newDevice);
          } catch (e) {
            print('Error parsing item: $e');
          }
        }

        // --- ГОТУЄМОСЯ ДО НАСТУПНОЇ ІТЕРАЦІЇ ---
        page++; // Наступна сторінка (1, 2, 3...)
        safetyCounter++; // +1 до запобіжника
      } else {
        print('API Error page $page: ${response.statusCode}');
        hasNextPage = false; // Зупиняємо цикл при помилці
      }
    }
  } catch (e) {
    print('Network Error: $e');
  }

  // Повертаємо повний список зібраний з усіх сторінок
  return allDevices;
}
