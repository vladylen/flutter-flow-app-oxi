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

// Якщо редактор дозволяє, залиште ці імпорти.
// Якщо ні - переконайтеся, що додали їх через меню налаштувань Action.
import 'dart:convert';
import 'dart:typed_data';

Future<FFUploadedFile?> prepareJsonFile(dynamic jsonInput) async {
  try {
    // 1. JSON у текст
    var encoder = JsonEncoder.withIndent("  ");
    String jsonString = encoder.convert(jsonInput);

    // 2. Текст у байти
    List<int> encodedBytes = utf8.encode(jsonString);

    // 3. Байти у файл
    // Тепер Uint8List буде працювати, бо ми додали імпорт
    return FFUploadedFile(
      bytes: Uint8List.fromList(encodedBytes),
      name: 'settings.json',
    );
  } catch (e) {
    print('Error converting file: $e');
    return null;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
