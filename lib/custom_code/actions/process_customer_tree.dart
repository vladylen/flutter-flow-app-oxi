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

Future<List<dynamic>> processCustomerTree(
  List<dynamic>? rawList,
  String? rootId,
) async {
  print("--- DEBUG START ---");

  // 1. ПЕРЕВІРКА ВХОДУ
  if (rawList == null || rawList.isEmpty) {
    print("DEBUG: Вхідний список пустий або null");
    return [];
  }
  print("DEBUG: Отримано записів: ${rawList.length}");
  if (rootId != null) print("DEBUG: Шукаємо Root ID: $rootId");

  // 2. СТВОРЕННЯ ЧИСТОГО СПИСКУ
  List<Map<String, dynamic>> cleanList = [];
  Set<String> allIds = {};
  Map<String, List<Map<String, dynamic>>> childrenMap = {};

  for (var item in rawList) {
    if (item == null) continue;

    // --- Видобуваємо ID ---
    String myId = "";
    try {
      if (item['id'] is Map) {
        myId = item['id']['id'].toString();
      } else {
        myId = item['id'].toString();
      }
    } catch (e) {
      print("DEBUG ERROR: Не вдалося дістати ID для запису: $item");
      continue;
    }

    // --- Видобуваємо Parent ID ---
    String? pId;
    if (item['parentCustomerId'] != null) {
      try {
        if (item['parentCustomerId'] is Map) {
          pId = item['parentCustomerId']['id'].toString();
        } else {
          pId = item['parentCustomerId'].toString();
        }
      } catch (e) {
        pId = null;
      }
    }

    // Створюємо чисту ноду
    Map<String, dynamic> cleanNode = {
      'id': myId,
      'parentCustomerId': pId,
      'title': (item['title'] ?? item['name'] ?? 'Без назви').toString(),
      'email': (item['email'] ?? '').toString(),
      'phone': (item['phone'] ?? '').toString(),
      'city': (item['city'] ?? '').toString(),
      'address': (item['address'] ?? '').toString(),
      'ui_level': "0"
    };

    cleanList.add(cleanNode);
    allIds.add(myId);

    // Групуємо
    if (pId != null) {
      if (!childrenMap.containsKey(pId)) {
        childrenMap[pId] = [];
      }
      childrenMap[pId]!.add(cleanNode);
    }
  }

  print("DEBUG: Успішно оброблено записів: ${cleanList.length}");

  // 3. ПОШУК КОРЕНІВ (Виправлена логіка)
  List<Map<String, dynamic>> rootNodes = [];

  // Якщо заданий конкретний rootId - шукаємо ТІЛЬКИ його
  if (rootId != null && rootId.isNotEmpty && rootId != "null") {
    var specificRoot =
        cleanList.firstWhere((node) => node['id'] == rootId, orElse: () => {});

    if (specificRoot.isNotEmpty) {
      print("DEBUG: Знайдено заданий Root ID: $rootId");
      rootNodes.add(specificRoot);
    } else {
      print("DEBUG: УВАГА! Заданий Root ID ($rootId) не знайдено у списку!");
      // Якщо не знайшли конкретного, може варто показати всіх сиріт?
      // Розкоментуйте нижче, якщо хочете фолбек:
      // print("DEBUG: Перемикаюсь на пошук всіх сиріт...");
    }
  }

  // Якщо rootNodes все ще пустий (rootId не заданий або не знайдений), шукаємо глобальні корені
  if (rootNodes.isEmpty) {
    for (var node in cleanList) {
      String? pId = node['parentCustomerId'];
      // Це корінь, якщо у нього немає батька АБО його батька немає в цьому списку
      if (pId == null || !allIds.contains(pId)) {
        rootNodes.add(node);
      }
    }
    print("DEBUG: Знайдено автоматичних коренів: ${rootNodes.length}");
  }

  // Сортування
  rootNodes.sort((a, b) {
    String nameA = a['title'].toString().toLowerCase();
    String nameB = b['title'].toString().toLowerCase();
    return nameA.compareTo(nameB);
  });

  // 4. РЕКУРСІЯ
  List<Map<String, dynamic>> finalSortedList = [];

  void buildTree(Map<String, dynamic> node, int level) {
    node['ui_level'] = level.toString();
    finalSortedList.add(node);

    String nodeId = node['id'];

    if (childrenMap.containsKey(nodeId)) {
      var myChildren = childrenMap[nodeId]!;

      myChildren.sort((a, b) {
        String nameA = a['title'].toString().toLowerCase();
        String nameB = b['title'].toString().toLowerCase();
        return nameA.compareTo(nameB);
      });

      for (var child in myChildren) {
        buildTree(child, level + 1);
      }
    }
  }

  for (var root in rootNodes) {
    buildTree(root, 0);
  }

  print("DEBUG: Фінальний список має ${finalSortedList.length} елементів");
  print("--- DEBUG END ---");

  return finalSortedList;
}
