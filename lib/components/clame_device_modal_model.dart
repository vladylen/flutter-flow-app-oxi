import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'clame_device_modal_widget.dart' show ClameDeviceModalWidget;
import 'package:flutter/material.dart';

class ClameDeviceModalModel extends FlutterFlowModel<ClameDeviceModalWidget> {
  ///  Local state fields for this component.

  bool showScanner = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for DeviceName widget.
  FocusNode? deviceNameFocusNode;
  TextEditingController? deviceNameTextController;
  String? Function(BuildContext, String?)? deviceNameTextControllerValidator;
  // State field(s) for ClaimingKey widget.
  FocusNode? claimingKeyFocusNode;
  TextEditingController? claimingKeyTextController;
  String? Function(BuildContext, String?)? claimingKeyTextControllerValidator;
  // Stores action output result for [Backend Call - API (Claim Device)] action in Button widget.
  ApiCallResponse? apiResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    deviceNameFocusNode?.dispose();
    deviceNameTextController?.dispose();

    claimingKeyFocusNode?.dispose();
    claimingKeyTextController?.dispose();
  }
}
