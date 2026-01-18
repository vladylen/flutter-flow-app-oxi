import '/flutter_flow/flutter_flow_util.dart';
import 'wi_fi_connect_modal_widget.dart' show WiFiConnectModalWidget;
import 'package:flutter/material.dart';

class WiFiConnectModalModel extends FlutterFlowModel<WiFiConnectModalWidget> {
  ///  Local state fields for this component.

  bool? isLoading;

  bool? refreshTrigger;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getCurrentWifiName] action in WiFiConnectModal widget.
  String? detectedSSID;
  // State field(s) for SSIDField widget.
  FocusNode? sSIDFieldFocusNode;
  TextEditingController? sSIDFieldTextController;
  String? Function(BuildContext, String?)? sSIDFieldTextControllerValidator;
  // State field(s) for PasswordField widget.
  FocusNode? passwordFieldFocusNode;
  TextEditingController? passwordFieldTextController;
  late bool passwordFieldVisibility;
  String? Function(BuildContext, String?)? passwordFieldTextControllerValidator;
  // Stores action output result for [Custom Action - runSmartConfig] action in ConnectButton widget.
  String? resultIP;

  @override
  void initState(BuildContext context) {
    passwordFieldVisibility = false;
  }

  @override
  void dispose() {
    sSIDFieldFocusNode?.dispose();
    sSIDFieldTextController?.dispose();

    passwordFieldFocusNode?.dispose();
    passwordFieldTextController?.dispose();
  }
}
