import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'reset_password_widget.dart' show ResetPasswordWidget;
import 'package:flutter/material.dart';

class ResetPasswordModel extends FlutterFlowModel<ResetPasswordWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for EmailRecovery widget.
  FocusNode? emailRecoveryFocusNode;
  TextEditingController? emailRecoveryTextController;
  String? Function(BuildContext, String?)? emailRecoveryTextControllerValidator;
  // Stores action output result for [Backend Call - API (ResetPassword)] action in Button widget.
  ApiCallResponse? apiResultmau;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailRecoveryFocusNode?.dispose();
    emailRecoveryTextController?.dispose();
  }
}
