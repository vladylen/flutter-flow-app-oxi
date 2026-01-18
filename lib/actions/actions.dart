import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';

Future autoLogin(BuildContext context) async {
  if (FFAppState().userToken != '') {
    context.pushNamed(DeviceListWidget.routeName);
  }
}
