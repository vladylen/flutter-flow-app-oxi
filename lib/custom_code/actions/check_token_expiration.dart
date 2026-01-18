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

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

Future<bool> checkTokenExpiration(String token) async {
  try {
    // Декодуємо токен (без перевірки підпису, нам потрібна лише дата)
    final jwt = JWT.decode(token);

    // Перевіряємо, чи є поле expiration ('exp')
    if (jwt.payload is Map && jwt.payload.containsKey('exp')) {
      // 'exp' — це час у секундах (Unix timestamp)
      final int exp = jwt.payload['exp'];
      final DateTime expirationDate =
          DateTime.fromMillisecondsSinceEpoch(exp * 1000);

      // Додаємо запас 10 секунд для надійності
      // Якщо поточний час > часу закінчення, значить токен "мертвий"
      final DateTime now = DateTime.now().add(const Duration(seconds: 10));

      return now.isAfter(expirationDate);
    }

    // Якщо в токені немає дати закінчення — вважаємо його недійсним
    return true;
  } catch (e) {
    // Якщо токен неможливо прочитати — він точно недійсний
    return true;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
