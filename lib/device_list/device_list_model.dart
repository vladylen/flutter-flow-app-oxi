import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'device_list_widget.dart' show DeviceListWidget;
import 'package:flutter/material.dart';

class DeviceListModel extends FlutterFlowModel<DeviceListWidget> {
  ///  Local state fields for this page.

  bool isSearchVisible = false;

  List<dynamic> sortedCustomersList = [];
  void addToSortedCustomersList(dynamic item) => sortedCustomersList.add(item);
  void removeFromSortedCustomersList(dynamic item) =>
      sortedCustomersList.remove(item);
  void removeAtIndexFromSortedCustomersList(int index) =>
      sortedCustomersList.removeAt(index);
  void insertAtIndexInSortedCustomersList(int index, dynamic item) =>
      sortedCustomersList.insert(index, item);
  void updateSortedCustomersListAtIndex(
          int index, Function(dynamic) updateFn) =>
      sortedCustomersList[index] = updateFn(sortedCustomersList[index]);

  List<DeviceDetailStruct> personalDevives = [];
  void addToPersonalDevives(DeviceDetailStruct item) =>
      personalDevives.add(item);
  void removeFromPersonalDevives(DeviceDetailStruct item) =>
      personalDevives.remove(item);
  void removeAtIndexFromPersonalDevives(int index) =>
      personalDevives.removeAt(index);
  void insertAtIndexInPersonalDevives(int index, DeviceDetailStruct item) =>
      personalDevives.insert(index, item);
  void updatePersonalDevivesAtIndex(
          int index, Function(DeviceDetailStruct) updateFn) =>
      personalDevives[index] = updateFn(personalDevives[index]);

  dynamic draftList;

  int currentTab = 1;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get Customer Devices)] action in DeviceList widget.
  ApiCallResponse? personalDevicesResult;
  // Stores action output result for [Backend Call - API (GetAttributes)] action in DeviceList widget.
  ApiCallResponse? atributesResult;
  // Stores action output result for [Custom Action - fetchUnassignedDevices] action in DeviceList widget.
  List<DeviceDetailStruct>? unassignedDevices;
  // Stores action output result for [Custom Action - ensureLocationEnabled] action in IconButton widget.
  bool? isLocationReady;
  // Stores action output result for [Backend Call - API (GetCustomerInfo)] action in IconButton widget.
  ApiCallResponse? customerInfoResult;
  // Stores action output result for [Backend Call - API (GetNotificationSettings)] action in IconButton widget.
  ApiCallResponse? notificationResult;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for SearchField widget.
  FocusNode? searchFieldFocusNode;
  TextEditingController? searchFieldTextController;
  String? Function(BuildContext, String?)? searchFieldTextControllerValidator;
  // Stores action output result for [Backend Call - API (UnclaimDevice)] action in IconButton widget.
  ApiCallResponse? unclaimPersonalResult;
  // Stores action output result for [Backend Call - API (getAllCustomersInfo)] action in Tab widget.
  ApiCallResponse? customersApiResult;
  // Stores action output result for [Custom Action - processCustomerTree] action in Tab widget.
  List<dynamic>? processedCustomers;
  // Stores action output result for [Custom Action - fetchAllPartnerDevices] action in Tab widget.
  List<DeviceDetailStruct>? fullListPartnersDevices;
  // State field(s) for SearchPartnersField widget.
  FocusNode? searchPartnersFieldFocusNode;
  TextEditingController? searchPartnersFieldTextController;
  String? Function(BuildContext, String?)?
      searchPartnersFieldTextControllerValidator;
  // Stores action output result for [Backend Call - API (UnclaimDevice)] action in IconButton widget.
  ApiCallResponse? unclaimResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    searchFieldFocusNode?.dispose();
    searchFieldTextController?.dispose();

    searchPartnersFieldFocusNode?.dispose();
    searchPartnersFieldTextController?.dispose();
  }
}
