import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_page_widget.dart' show LoginPageWidget;
import 'package:flutter/material.dart';

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - checkTokenExpiration] action in LoginPage widget.
  bool? isTokenExpired;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for emailAddressReg widget.
  FocusNode? emailAddressRegFocusNode;
  TextEditingController? emailAddressRegTextController;
  String? Function(BuildContext, String?)?
      emailAddressRegTextControllerValidator;
  // State field(s) for nameInput widget.
  FocusNode? nameInputFocusNode;
  TextEditingController? nameInputTextController;
  String? Function(BuildContext, String?)? nameInputTextControllerValidator;
  // State field(s) for lastnameInput widget.
  FocusNode? lastnameInputFocusNode;
  TextEditingController? lastnameInputTextController;
  String? Function(BuildContext, String?)? lastnameInputTextControllerValidator;
  // State field(s) for passwordInputReg widget.
  FocusNode? passwordInputRegFocusNode;
  TextEditingController? passwordInputRegTextController;
  late bool passwordInputRegVisibility;
  String? Function(BuildContext, String?)?
      passwordInputRegTextControllerValidator;
  // State field(s) for passwordInputRegConf widget.
  FocusNode? passwordInputRegConfFocusNode;
  TextEditingController? passwordInputRegConfTextController;
  late bool passwordInputRegConfVisibility;
  String? Function(BuildContext, String?)?
      passwordInputRegConfTextControllerValidator;
  // Stores action output result for [Backend Call - API (Register User)] action in Button widget.
  ApiCallResponse? apiResult28s;
  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  // State field(s) for passwordInput widget.
  FocusNode? passwordInputFocusNode;
  TextEditingController? passwordInputTextController;
  late bool passwordInputVisibility;
  String? Function(BuildContext, String?)? passwordInputTextControllerValidator;
  // Stores action output result for [Backend Call - API (Login)] action in Button widget.
  ApiCallResponse? apiResultmxu;
  // Stores action output result for [Backend Call - API (Get User Info)] action in Button widget.
  ApiCallResponse? userInfoResult;
  bool bioResult = false;
  // Stores action output result for [Backend Call - API (Login)] action in IconButton widget.
  ApiCallResponse? apiResultmxu1;
  // Stores action output result for [Backend Call - API (Get User Info)] action in IconButton widget.
  ApiCallResponse? userInfoResultBio;

  @override
  void initState(BuildContext context) {
    passwordInputRegVisibility = false;
    passwordInputRegConfVisibility = false;
    passwordInputVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    emailAddressRegFocusNode?.dispose();
    emailAddressRegTextController?.dispose();

    nameInputFocusNode?.dispose();
    nameInputTextController?.dispose();

    lastnameInputFocusNode?.dispose();
    lastnameInputTextController?.dispose();

    passwordInputRegFocusNode?.dispose();
    passwordInputRegTextController?.dispose();

    passwordInputRegConfFocusNode?.dispose();
    passwordInputRegConfTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    passwordInputFocusNode?.dispose();
    passwordInputTextController?.dispose();
  }
}
