import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'edit_device_modal_widget.dart' show EditDeviceModalWidget;
import 'package:flutter/material.dart';

class EditDeviceModalModel extends FlutterFlowModel<EditDeviceModalWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for DeviceName widget.
  FocusNode? deviceNameFocusNode;
  TextEditingController? deviceNameTextController;
  String? Function(BuildContext, String?)? deviceNameTextControllerValidator;
  // State field(s) for DeviceProfile widget.
  FocusNode? deviceProfileFocusNode;
  TextEditingController? deviceProfileTextController;
  String? Function(BuildContext, String?)? deviceProfileTextControllerValidator;
  // State field(s) for DeviceUID widget.
  FocusNode? deviceUIDFocusNode;
  TextEditingController? deviceUIDTextController;
  String? Function(BuildContext, String?)? deviceUIDTextControllerValidator;
  // Stores action output result for [Backend Call - API (Rename Device)] action in Button widget.
  ApiCallResponse? apiResultklh;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    deviceNameFocusNode?.dispose();
    deviceNameTextController?.dispose();

    deviceProfileFocusNode?.dispose();
    deviceProfileTextController?.dispose();

    deviceUIDFocusNode?.dispose();
    deviceUIDTextController?.dispose();
  }
}
