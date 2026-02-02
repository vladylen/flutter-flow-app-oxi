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

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<DeviceDetailStruct>> fetchAllPartnerDevices(
  List<dynamic>? partnersList,
  String authToken,
  String baseUrl,
) async {
  if (partnersList == null || partnersList.isEmpty) {
    return [];
  }

  final List<DeviceDetailStruct> resultDevices = [];

  List<Future<void>> requests = partnersList.map((partner) async {
    try {
      if (partner == null) return;

      String partnerId = '';
      if (partner['id'] is Map) {
        partnerId = partner['id']['id'].toString();
      } else {
        partnerId = partner['id'].toString();
      }

      String partnerTitle =
          (partner['title'] ?? partner['name'] ?? '').toString();

      final url = Uri.parse(
          '$baseUrl/api/customer/$partnerId/deviceInfos?pageSize=1000&page=0');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-Authorization': 'Bearer $authToken',
        },
      );

      if (response.statusCode == 200) {
        final decodedResponse = jsonDecode(utf8.decode(response.bodyBytes));

        List<dynamic> rawDevices = [];
        if (decodedResponse is Map && decodedResponse.containsKey('data')) {
          rawDevices = decodedResponse['data'];
        } else if (decodedResponse is List) {
          rawDevices = decodedResponse;
        }

        for (var d in rawDevices) {
          try {
            // --- 1. Прості поля ---
            String safeName = d['name']?.toString() ?? 'Unnamed';
            String safeType = d['type']?.toString() ?? 'default';
            String? safeLabel = d['label']?.toString();
            if (safeLabel != null && safeLabel.isEmpty) safeLabel = null;

            String safeOwner = d['ownerName']?.toString() ?? partnerTitle;
            bool safeActive = d['active'] ?? false;
            int safeCreatedTime = d['createdTime'] ?? 0;
            int safeVersion = d['version'] ?? 0;

            // --- 2. СТВОРЕННЯ ID ---
            var rawIdObject = d['id'];
            String innerIdVal = "";
            String innerTypeVal = "DEVICE";

            if (rawIdObject is Map) {
              innerIdVal = rawIdObject['id'].toString();
              innerTypeVal = rawIdObject['entityType']?.toString() ?? "DEVICE";
            } else {
              innerIdVal = rawIdObject.toString();
            }

            final idObject =
                createIdStruct(id: innerIdVal, entityType: innerTypeVal);

            // --- 3. СТВОРЕННЯ OWNER ID ---
            var rawOwnerId = d['ownerId'];
            EntityIdStruct? ownerIdStruct;

            if (rawOwnerId != null && rawOwnerId is Map) {
              ownerIdStruct = createEntityIdStruct(
                  id: rawOwnerId['id'].toString(),
                  entityType:
                      rawOwnerId['entityType']?.toString() ?? "CUSTOMER");
            }

            // --- 4. НОВЕ: СТВОРЕННЯ TENANT ID ---
            var rawTenantId = d['tenantId'];
            EntityIdStruct? tenantIdStruct;

            if (rawTenantId != null && rawTenantId is Map) {
              tenantIdStruct = createEntityIdStruct(
                  id: rawTenantId['id'].toString(),
                  entityType:
                      rawTenantId['entityType']?.toString() ?? "TENANT");
            }

            // --- 5. НОВЕ: СТВОРЕННЯ DEVICE PROFILE ID ---
            var rawProfileId = d['deviceProfileId'];
            EntityIdStruct? deviceProfileIdStruct;

            if (rawProfileId != null && rawProfileId is Map) {
              deviceProfileIdStruct = createEntityIdStruct(
                  id: rawProfileId['id'].toString(),
                  entityType: rawProfileId['entityType']?.toString() ??
                      "DEVICE_PROFILE");
            }

            // --- 6. ЗБИРАЄМО ВСЕ РАЗОМ ---
            final newDevice = createDeviceDetailStruct(
              name: safeName,
              type: safeType,
              active: safeActive,
              createdTime: safeCreatedTime,
              version: safeVersion,
              label: safeLabel,
              ownerName: safeOwner,
              id: idObject,
              ownerId: ownerIdStruct,
              // Додаємо нові поля сюди:
              tenantId: tenantIdStruct,
              deviceProfileId: deviceProfileIdStruct,
            );

            resultDevices.add(newDevice);
          } catch (e) {
            print('Error parsing device item: $e');
          }
        }
      }
    } catch (e) {
      print('Network error parsing partner $partner: $e');
    }
  }).toList();

  await Future.wait(requests);

  return resultDevices;
}
