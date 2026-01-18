import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'customer_profile_widget.dart' show CustomerProfileWidget;
import 'package:flutter/material.dart';

class CustomerProfileModel extends FlutterFlowModel<CustomerProfileWidget> {
  ///  Local state fields for this component.

  List<dynamic> languageList = [];
  void addToLanguageList(dynamic item) => languageList.add(item);
  void removeFromLanguageList(dynamic item) => languageList.remove(item);
  void removeAtIndexFromLanguageList(int index) => languageList.removeAt(index);
  void insertAtIndexInLanguageList(int index, dynamic item) =>
      languageList.insert(index, item);
  void updateLanguageListAtIndex(int index, Function(dynamic) updateFn) =>
      languageList[index] = updateFn(languageList[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for NameInput widget.
  FocusNode? nameInputFocusNode;
  TextEditingController? nameInputTextController;
  String? Function(BuildContext, String?)? nameInputTextControllerValidator;
  // State field(s) for PhoneInput widget.
  FocusNode? phoneInputFocusNode;
  TextEditingController? phoneInputTextController;
  String? Function(BuildContext, String?)? phoneInputTextControllerValidator;
  // State field(s) for CountryInput widget.
  FocusNode? countryInputFocusNode;
  TextEditingController? countryInputTextController;
  String? Function(BuildContext, String?)? countryInputTextControllerValidator;
  // State field(s) for CityInput widget.
  FocusNode? cityInputFocusNode;
  TextEditingController? cityInputTextController;
  String? Function(BuildContext, String?)? cityInputTextControllerValidator;
  // State field(s) for AddressInput widget.
  FocusNode? addressInputFocusNode;
  TextEditingController? addressInputTextController;
  String? Function(BuildContext, String?)? addressInputTextControllerValidator;
  // State field(s) for emaiiStatus widget.
  bool? emaiiStatusValue;
  // State field(s) for waStatus widget.
  bool? waStatusValue;
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Backend Call - API (GetCustomerInfo)] action in Button widget.
  ApiCallResponse? customerInfoResult;
  // Stores action output result for [Custom Action - prepareCustomerJson] action in Button widget.
  dynamic readyToSaveJson;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameInputFocusNode?.dispose();
    nameInputTextController?.dispose();

    phoneInputFocusNode?.dispose();
    phoneInputTextController?.dispose();

    countryInputFocusNode?.dispose();
    countryInputTextController?.dispose();

    cityInputFocusNode?.dispose();
    cityInputTextController?.dispose();

    addressInputFocusNode?.dispose();
    addressInputTextController?.dispose();
  }
}
