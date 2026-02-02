import '/backend/api_requests/api_calls.dart';
import '/components/service_settings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'device_details_widget.dart' show DeviceDetailsWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class DeviceDetailsModel extends FlutterFlowModel<DeviceDetailsWidget> {
  ///  Local state fields for this page.

  String? currentBoilerTemp;

  String? currentDHWtemp;

  String? setBoilerTemp;

  String? setDHWTemp;

  int? activeTabIndex = 1;

  String? stokerTemp;

  String? photoSensor;

  String? flueGasTemp;

  String? fan1;

  String? fan2;

  String? consumption;

  String? currentPower;

  String? runtime;

  String? numberIgnitions;

  String? wifi;

  String? eMode;

  String? eAlarm;

  int selectedTab = 1;

  int tempBuffer = 0;

  int boilerState = 0;

  int omState = 1;

  String? cPwrLvl;

  String? cPriority;

  String? cFuel;

  List<dynamic> pwrLvlFuelPriority = [];
  void addToPwrLvlFuelPriority(dynamic item) => pwrLvlFuelPriority.add(item);
  void removeFromPwrLvlFuelPriority(dynamic item) =>
      pwrLvlFuelPriority.remove(item);
  void removeAtIndexFromPwrLvlFuelPriority(int index) =>
      pwrLvlFuelPriority.removeAt(index);
  void insertAtIndexInPwrLvlFuelPriority(int index, dynamic item) =>
      pwrLvlFuelPriority.insert(index, item);
  void updatePwrLvlFuelPriorityAtIndex(int index, Function(dynamic) updateFn) =>
      pwrLvlFuelPriority[index] = updateFn(pwrLvlFuelPriority[index]);

  bool isSettingsComponentVisible = true;

  String? cDhwHyst = '';

  String? cDhwDesinfection;

  String? iFeeder = '--';

  String? iStocker = '--';

  String? iClean = '--';

  String? iIgnitor = '--';

  String? iOutdoortemp = '--';

  String? iBoilerpump = '--';

  String? iOutput2 = '--';

  String? iProcversion = '--';

  String? iWifiversion = '--';

  String? iPanelversion = '--';

  String? iThermostatRt = '--';

  String? iThermostatCo2 = '--';

  String? targetProcVersion;

  String? targetWiFiVersion;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (RpcGetConfig)] action in DeviceDetails widget.
  ApiCallResponse? configFromServer;
  InstantTimer? instantTimer;
  // Stores action output result for [Backend Call - API (Get Latest Telemetry)] action in DeviceDetails widget.
  ApiCallResponse? tlelemetry;
  // Stores action output result for [Custom Action - prepareJsonFile] action in IconButton widget.
  FFUploadedFile? readyToDownload;
  bool isDataUploading_uploadedConfigBar = false;
  FFUploadedFile uploadedLocalFile_uploadedConfigBar =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - convertBytesToJson] action in IconButton widget.
  dynamic uploadedSettings;
  // Stores action output result for [Backend Call - API (RpcSaveConfig)] action in IconButton widget.
  ApiCallResponse? apiConfigResulUploadingBar;
  // Stores action output result for [Backend Call - API (GetCustomerInfo)] action in IconButton widget.
  ApiCallResponse? customerInfoResult;
  // Stores action output result for [Backend Call - API (GetNotificationSettings)] action in IconButton widget.
  ApiCallResponse? notificatioResultDD;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for setBoilertemp widget.
  int? setBoilertempValue;
  // Stores action output result for [Backend Call - API (SetBoilerTemp)] action in setBoilertemp widget.
  ApiCallResponse? apiResultdr0;
  // State field(s) for setDHWtemp widget.
  int? setDHWtempValue;
  // Stores action output result for [Backend Call - API (SetDHWTemp)] action in setDHWtemp widget.
  ApiCallResponse? apiResulDHW;
  // Stores action output result for [Backend Call - API (StartStopBoiler)] action in Button widget.
  ApiCallResponse? apiResult7gu;
  // Stores action output result for [Backend Call - API (RebootDevice)] action in IconButton widget.
  ApiCallResponse? apiResult8sm;
  // State field(s) for pwrlwlController widget.
  int? pwrlwlControllerValue;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in pwrlwlController widget.
  ApiCallResponse? apiResulto3d;
  // State field(s) for dhwHystController widget.
  int? dhwHystControllerValue;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in dhwHystController widget.
  ApiCallResponse? apiResult17g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult18g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult19g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult20g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult21g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult22g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult23g;
  // Stores action output result for [Backend Call - API (UpdateCustomerSettings)] action in Button widget.
  ApiCallResponse? apiResult24g;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController3;

  // Stores action output result for [Backend Call - API (UpdateWiFiModule)] action in Button widget.
  ApiCallResponse? apiResultcx6;
  // Stores action output result for [Backend Call - API (UpdateSTMModule)] action in Button widget.
  ApiCallResponse? apiResultcx7;
  // Stores action output result for [Backend Call - API (RebootDevice)] action in Button widget.
  ApiCallResponse? apiResultcx8;
  // Model for ServiceSettings component.
  late ServiceSettingsModel serviceSettingsModel;
  // Stores action output result for [Backend Call - API (RpcSaveConfig)] action in FloatingActionButton widget.
  ApiCallResponse? apiConfigResulthbh;

  @override
  void initState(BuildContext context) {
    serviceSettingsModel = createModel(context, () => ServiceSettingsModel());
  }

  @override
  void dispose() {
    instantTimer?.cancel();
    tabBarController?.dispose();
    expandableExpandableController1.dispose();
    expandableExpandableController2.dispose();
    expandableExpandableController3.dispose();
    serviceSettingsModel.dispose();
  }
}
