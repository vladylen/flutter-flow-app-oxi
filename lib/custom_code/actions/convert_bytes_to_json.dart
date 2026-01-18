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

Future<dynamic> convertBytesToJson(FFUploadedFile? uploadedFile) async {
  try {
    // 1. Перевірка на пустоту
    if (uploadedFile == null || uploadedFile.bytes == null) {
      return null;
    }

    // 2. Декодуємо байти в текст (UTF-8)
    String fileContent = utf8.decode(uploadedFile.bytes!);

    // 3. Перетворюємо текст у JSON об'єкт
    return jsonDecode(fileContent);
  } catch (e) {
    print('Error parsing file: $e');
    return null;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
