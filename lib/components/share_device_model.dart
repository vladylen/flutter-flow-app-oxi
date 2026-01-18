import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'share_device_widget.dart' show ShareDeviceWidget;
import 'package:flutter/material.dart';

class ShareDeviceModel extends FlutterFlowModel<ShareDeviceWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for CustomerID widget.
  FocusNode? customerIDFocusNode;
  TextEditingController? customerIDTextController;
  String? Function(BuildContext, String?)? customerIDTextControllerValidator;
  // Stores action output result for [Backend Call - API (assignDeviceToCustomer)] action in Button widget.
  ApiCallResponse? apiResultmau;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    customerIDFocusNode?.dispose();
    customerIDTextController?.dispose();
  }
}
