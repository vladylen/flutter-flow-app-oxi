import '/backend/api_requests/api_calls.dart';
import '/components/customer_profile_widget.dart';
import '/components/service_settings_widget.dart';
import '/flutter_flow/flutter_flow_button_tabbar.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'device_details_model.dart';
export 'device_details_model.dart';

class DeviceDetailsWidget extends StatefulWidget {
  const DeviceDetailsWidget({
    super.key,
    required this.deviceId,
    required this.deviceLabel,
    required this.customerTitle,
    required this.isActive,
  });

  final String? deviceId;
  final String? deviceLabel;
  final String? customerTitle;
  final bool? isActive;

  static String routeName = 'DeviceDetails';
  static String routePath = '/deviceDetails';

  @override
  State<DeviceDetailsWidget> createState() => _DeviceDetailsWidgetState();
}

class _DeviceDetailsWidgetState extends State<DeviceDetailsWidget>
    with TickerProviderStateMixin {
  late DeviceDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DeviceDetailsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.isActive!) {
        _model.configFromServer = await ThingsBoardGroup.rpcGetConfigCall.call(
          deviceId: widget.deviceId,
          token: FFAppState().userToken,
        );

        FFAppState().masterConfigJson = getJsonField(
          (_model.configFromServer?.jsonBody ?? ''),
          r'''$.serviceConfiguration''',
        );
        safeSetState(() {});
        _model.instantTimer = InstantTimer.periodic(
          duration: Duration(milliseconds: 2000),
          callback: (timer) async {
            if (_model.activeTabIndex! < 3) {
              _model.tlelemetry =
                  await ThingsBoardGroup.getLatestTelemetryCall.call(
                token: FFAppState().userToken,
                deviceId: widget.deviceId,
              );

              _model.currentBoilerTemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.boilerTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.currentDHWtemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.dhwTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.setBoilerTemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.setBoilerTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.setDHWTemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.setDhwTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.stokerTemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iStokerTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.photoSensor = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iPhoto(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.flueGasTemp = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iFlueGasTemp(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.fan1 = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iFan1(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.fan2 = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iFan2(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.consumption = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iFuel(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.currentPower = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iPower(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.runtime = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iRuntime(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.numberIgnitions = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iIgnition(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.wifi = valueOrDefault<String>(
                ThingsBoardGroup.getLatestTelemetryCall.iWiFilvl(
                  (_model.tlelemetry?.jsonBody ?? ''),
                ),
                '--',
              );
              _model.eMode = ThingsBoardGroup.getLatestTelemetryCall.eMode(
                (_model.tlelemetry?.jsonBody ?? ''),
              );
              _model.eAlarm = ThingsBoardGroup.getLatestTelemetryCall.eAlarm(
                (_model.tlelemetry?.jsonBody ?? ''),
              );
              safeSetState(() {});
              _model.pwrLvlPriorityFuelResult =
                  await HomeScreenGroup.getPwrLvlPriorityFuelCall.call(
                deviceId: widget.deviceId,
                token: FFAppState().userToken,
              );

              _model.pwrLvlFuelPriority =
                  (_model.pwrLvlPriorityFuelResult?.jsonBody ?? '')
                      .toList()
                      .cast<dynamic>();
              safeSetState(() {});
              safeSetState(() {});
            } else {
              return;
            }
          },
          startImmediately: true,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Device is not active!',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).error,
          ),
        );
      }
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 6,
      initialIndex: min(
          valueOrDefault<int>(
            widget.isActive! ? 0 : 2,
            0,
          ),
          5),
    )..addListener(() => safeSetState(() {}));

    _model.expandableExpandableController =
        ExpandableController(initialExpanded: true);
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        floatingActionButton: Visibility(
          visible: _model.activeTabIndex == 6,
          child: Opacity(
            opacity: 0.8,
            child: Align(
              alignment: AlignmentDirectional(-0.8, 0.8),
              child: WebViewAware(
                child: FloatingActionButton(
                  onPressed: () async {
                    _model.apiConfigResulthbh =
                        await ThingsBoardGroup.rpcSaveConfigCall.call(
                      configJsonJson: _model.serviceSettingsModel.configJson,
                      deviceId: widget.deviceId,
                      token: FFAppState().userToken,
                    );

                    if ((_model.apiConfigResulthbh?.succeeded ?? true)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            functions.getSettingsSavedMessage(
                                FFLocalizations.of(context).languageCode),
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor: FlutterFlowTheme.of(context).success,
                        ),
                      );
                      FFAppState().masterConfigJson =
                          _model.serviceSettingsModel.configJson!;
                      safeSetState(() {});
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            (_model.apiConfigResulthbh?.jsonBody ?? '')
                                .toString(),
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor: FlutterFlowTheme.of(context).error,
                        ),
                      );
                    }

                    safeSetState(() {});
                  },
                  backgroundColor: FlutterFlowTheme.of(context).primary,
                  elevation: 8.0,
                  child: Icon(
                    Icons.save_as,
                    color: FlutterFlowTheme.of(context).secondaryText,
                    size: 24.0,
                  ),
                ),
              ),
            ),
          ),
        ),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primary,
            automaticallyImplyLeading: false,
            leading: FlutterFlowIconButton(
              borderRadius: 8.0,
              buttonSize: 40.0,
              fillColor: FlutterFlowTheme.of(context).primary,
              icon: Icon(
                Icons.chevron_left,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 24.0,
              ),
              onPressed: () async {
                context.safePop();
              },
            ),
            title: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                  valueOrDefault<String>(
                    widget.customerTitle,
                    'Name',
                  ),
                  maxLines: 1,
                  minFontSize: 8.0,
                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                        font: GoogleFonts.outfit(
                          fontWeight: FontWeight.normal,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 22.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                ),
                AutoSizeText(
                  valueOrDefault<String>(
                    widget.deviceLabel,
                    'Device',
                  ),
                  maxLines: 1,
                  minFontSize: 8.0,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'GothamPRO Narrow',
                        letterSpacing: 0.0,
                      ),
                ),
              ],
            ),
            actions: [
              Visibility(
                visible: _model.activeTabIndex == 6,
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onLongPress: () async {
                    _model.readyToDownload = await actions.prepareJsonFile(
                      _model.serviceSettingsModel.configJson!,
                    );
                    await downloadFile(
                      filename: 'ServiceSettings.json',
                      uploadedFile: _model.readyToDownload!,
                    );

                    safeSetState(() {});
                  },
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).primary,
                    icon: Icon(
                      Icons.download_sharp,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 30.0,
                    ),
                    onPressed: () async {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            functions.getDownloadMessage(
                                FFLocalizations.of(context).languageCode),
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor:
                              FlutterFlowTheme.of(context).secondary,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Visibility(
                visible: _model.activeTabIndex == 6,
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onLongPress: () async {
                    final selectedFiles = await selectFiles(
                      multiFile: false,
                    );
                    if (selectedFiles != null) {
                      safeSetState(() =>
                          _model.isDataUploading_uploadedConfigBar = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      try {
                        selectedUploadedFiles = selectedFiles
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  originalFilename: m.originalFilename,
                                ))
                            .toList();
                      } finally {
                        _model.isDataUploading_uploadedConfigBar = false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedFiles.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadedConfigBar =
                              selectedUploadedFiles.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    if ((_model.uploadedLocalFile_uploadedConfigBar.bytes
                                ?.isNotEmpty ??
                            false)) {
                      _model.uploadedSettings =
                          await actions.convertBytesToJson(
                        _model.uploadedLocalFile_uploadedConfigBar,
                      );
                      FFAppState().masterConfigJson = _model.uploadedSettings!;
                      safeSetState(() {});
                      _model.apiConfigResulUploadingBar =
                          await ThingsBoardGroup.rpcSaveConfigCall.call(
                        configJsonJson: FFAppState().masterConfigJson,
                        deviceId: widget.deviceId,
                        token: FFAppState().userToken,
                      );

                      if ((_model.apiConfigResulUploadingBar?.succeeded ??
                          true)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Settings Restored successfully!',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );
                        _model.isSettingsComponentVisible = false;
                        safeSetState(() {});
                        await Future.delayed(
                          Duration(
                            milliseconds: 50,
                          ),
                        );
                        _model.isSettingsComponentVisible = true;
                        safeSetState(() {});
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              (_model.apiConfigResulUploadingBar?.jsonBody ??
                                      '')
                                  .toString(),
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor: FlutterFlowTheme.of(context).error,
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Choose correct file!',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor: FlutterFlowTheme.of(context).error,
                        ),
                      );
                    }

                    safeSetState(() {});
                  },
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).primary,
                    icon: Icon(
                      Icons.upload_sharp,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 30.0,
                    ),
                    onPressed: () async {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            functions.getUploadMessage(
                                FFLocalizations.of(context).languageCode),
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                          duration: Duration(milliseconds: 4000),
                          backgroundColor:
                              FlutterFlowTheme.of(context).secondary,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 2.0, 0.0),
                child: FlutterFlowIconButton(
                  borderRadius: 8.0,
                  buttonSize: 50.0,
                  fillColor: FlutterFlowTheme.of(context).primary,
                  icon: Icon(
                    Icons.person_outline_sharp,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 30.0,
                  ),
                  onPressed: () async {
                    _model.customerInfoResult =
                        await ThingsBoardGroup.getCustomerInfoCall.call(
                      customerId: FFAppState().customerId,
                      token: FFAppState().userToken,
                    );

                    FFAppState().customerEmail =
                        ThingsBoardGroup.getCustomerInfoCall.customerEmail(
                      (_model.customerInfoResult?.jsonBody ?? ''),
                    )!;
                    safeSetState(() {});
                    _model.notificatioResultDD =
                        await HomeScreenGroup.getNotificationSettingsCall.call(
                      token: FFAppState().userToken,
                    );

                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      context: context,
                      builder: (context) {
                        return WebViewAware(
                          child: GestureDetector(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: CustomerProfileWidget(
                                currentName: valueOrDefault<String>(
                                  ThingsBoardGroup.getCustomerInfoCall
                                      .customerName(
                                    (_model.customerInfoResult?.jsonBody ?? ''),
                                  ),
                                  '--',
                                ),
                                currentPhone: valueOrDefault<String>(
                                  ThingsBoardGroup.getCustomerInfoCall
                                      .customerPhone(
                                    (_model.customerInfoResult?.jsonBody ?? ''),
                                  ),
                                  '--',
                                ),
                                currentCountry: valueOrDefault<String>(
                                  ThingsBoardGroup.getCustomerInfoCall
                                      .customeCountry(
                                    (_model.customerInfoResult?.jsonBody ?? ''),
                                  ),
                                  '--',
                                ),
                                currentCity: valueOrDefault<String>(
                                  ThingsBoardGroup.getCustomerInfoCall
                                      .customerCity(
                                    (_model.customerInfoResult?.jsonBody ?? ''),
                                  ),
                                  '--',
                                ),
                                currentAddress: valueOrDefault<String>(
                                  ThingsBoardGroup.getCustomerInfoCall
                                      .customerAddress(
                                    (_model.customerInfoResult?.jsonBody ?? ''),
                                  ),
                                  '--',
                                ),
                                currentService: FFAppState().serviceRights,
                                currentEmail: ThingsBoardGroup
                                    .getCustomerInfoCall
                                    .customerEmail(
                                  (_model.customerInfoResult?.jsonBody ?? ''),
                                ),
                                waNotification: HomeScreenGroup
                                    .getNotificationSettingsCall
                                    .waNotifStatus(
                                  (_model.notificatioResultDD?.jsonBody ?? ''),
                                ),
                                emailNotification: HomeScreenGroup
                                    .getNotificationSettingsCall
                                    .emailNotifStatus(
                                  (_model.notificatioResultDD?.jsonBody ?? ''),
                                ),
                                onLogoutAction: () async {
                                  _model.pwrLvlFuelPriority = [];
                                  safeSetState(() {});
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));

                    safeSetState(() {});
                  },
                ),
              ),
            ],
            centerTitle: false,
            elevation: 0.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: Column(
            children: [
              Expanded(
                child: TabBarView(
                  controller: _model.tabBarController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    Stack(
                      children: [
                        if (widget.isActive ?? true)
                          Builder(
                            builder: (context) {
                              if ((_model.setBoilerTemp != null &&
                                      _model.setBoilerTemp != '') &&
                                  (FFAppState().masterConfigJson != null)) {
                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: Image.asset(
                                              'assets/images/120.jpg',
                                            ).image,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 10.0, 0.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  FaIcon(
                                                    FontAwesomeIcons.playCircle,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    size: 30.0,
                                                  ),
                                                  Stack(
                                                    children: [
                                                      if ('${getJsonField(
                                                            FFAppState()
                                                                .masterConfigJson,
                                                            r'''$.equipment.inputs_outputs.output_2.status''',
                                                          ).toString()}' ==
                                                          'dhw')
                                                        Icon(
                                                          Icons
                                                              .water_drop_sharp,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          size: 30.0,
                                                        ),
                                                      if ('${getJsonField(
                                                            FFAppState()
                                                                .masterConfigJson,
                                                            r'''$.equipment.inputs_outputs.output_2.status''',
                                                          ).toString()}' ==
                                                          'recirculation_pump')
                                                        FaIcon(
                                                          FontAwesomeIcons
                                                              .playCircle,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          size: 30.0,
                                                        ),
                                                      if ('${getJsonField(
                                                            FFAppState()
                                                                .masterConfigJson,
                                                            r'''$.equipment.inputs_outputs.output_2.status''',
                                                          ).toString()}' ==
                                                          'exhaust_fan')
                                                        FaIcon(
                                                          FontAwesomeIcons.fan,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          size: 30.0,
                                                        ),
                                                    ],
                                                  ),
                                                  Stack(
                                                    children: [
                                                      FaIcon(
                                                        FontAwesomeIcons
                                                            .temperatureLow,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 30.0,
                                                      ),
                                                      FaIcon(
                                                        FontAwesomeIcons
                                                            .temperatureHigh,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 30.0,
                                                      ),
                                                    ],
                                                  ),
                                                  Stack(
                                                    children: [
                                                      if (functions.getPwrLvlPriorityFuelValue(
                                                              _model
                                                                  .pwrLvlFuelPriority
                                                                  .toList(),
                                                              'c_priority') ==
                                                          'winter')
                                                        FaIcon(
                                                          FontAwesomeIcons
                                                              .snowflake,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 30.0,
                                                        ),
                                                      if (functions.getPwrLvlPriorityFuelValue(
                                                              _model
                                                                  .pwrLvlFuelPriority
                                                                  .toList(),
                                                              'c_priority') ==
                                                          'summer')
                                                        Icon(
                                                          Icons.wb_sunny,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 30.0,
                                                        ),
                                                    ],
                                                  ),
                                                  Icon(
                                                    Icons.local_fire_department,
                                                    color: functions.stringToInt(
                                                                _model
                                                                    .photoSensor) >
                                                            functions
                                                                .stringToInt(
                                                                    getJsonField(
                                                              FFAppState()
                                                                  .masterConfigJson,
                                                              r'''$.ignition.ignition_threshold''',
                                                            ).toString())
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .primaryBackground,
                                                    size: 30.0,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Divider(
                                              thickness: 2.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 4.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      _model.selectedTab = 1;
                                                      safeSetState(() {});
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      '205ogen8' /* Heating */,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 30.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color: _model
                                                                  .selectedTab ==
                                                              1
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .primary
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryBackground,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                color: _model
                                                                            .selectedTab ==
                                                                        1
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      elevation: 3.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          4.0, 0.0, 0.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      _model.selectedTab = 2;
                                                      safeSetState(() {});
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      '2tzfk1t7' /* DHW */,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 30.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color: _model
                                                                  .selectedTab ==
                                                              2
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .primary
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryBackground,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                color: _model
                                                                            .selectedTab ==
                                                                        2
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      elevation: 3.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    10.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.25,
                                                          child: Stack(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            children: [
                                                              if (_model
                                                                      .selectedTab ==
                                                                  1)
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'rred7d9g' /* BOILER */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'GothamPRO Narrow',
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              if (_model
                                                                      .selectedTab ==
                                                                  2)
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'y78v0ryn' /* DHW */,
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'GothamPRO Narrow',
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Stack(
                                                        children: [
                                                          if (_model
                                                                  .selectedTab ==
                                                              1)
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Container(
                                                                width: 200.0,
                                                                height: 40.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                ),
                                                                child:
                                                                    FlutterFlowCountController(
                                                                  decrementIconBuilder:
                                                                      (enabled) =>
                                                                          Icon(
                                                                    Icons
                                                                        .remove_rounded,
                                                                    color: enabled
                                                                        ? FlutterFlowTheme.of(context)
                                                                            .secondaryText
                                                                        : FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                    size: 35.0,
                                                                  ),
                                                                  incrementIconBuilder:
                                                                      (enabled) =>
                                                                          Icon(
                                                                    Icons
                                                                        .add_rounded,
                                                                    color: enabled
                                                                        ? FlutterFlowTheme.of(context)
                                                                            .secondaryText
                                                                        : FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                    size: 35.0,
                                                                  ),
                                                                  countBuilder:
                                                                      (count) =>
                                                                          Text(
                                                                    count
                                                                        .toString(),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .override(
                                                                          fontFamily:
                                                                              'GothamPRO Narrow',
                                                                          fontSize:
                                                                              30.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                  count: _model
                                                                          .setBoilertempValue ??=
                                                                      valueOrDefault<
                                                                          int>(
                                                                    functions.stringToInt(
                                                                        valueOrDefault<
                                                                            String>(
                                                                      _model
                                                                          .setBoilerTemp,
                                                                      '0',
                                                                    )),
                                                                    50,
                                                                  ),
                                                                  updateCount:
                                                                      (count) async {
                                                                    safeSetState(() =>
                                                                        _model.setBoilertempValue =
                                                                            count);
                                                                    var _shouldSetState =
                                                                        false;
                                                                    _model.tempBuffer =
                                                                        _model
                                                                            .setBoilertempValue!;
                                                                    safeSetState(
                                                                        () {});
                                                                    await Future
                                                                        .delayed(
                                                                      Duration(
                                                                        milliseconds:
                                                                            2000,
                                                                      ),
                                                                    );
                                                                    if (_model
                                                                            .setBoilertempValue ==
                                                                        _model
                                                                            .tempBuffer) {
                                                                      _model.apiResultdr0 = await HomeScreenGroup
                                                                          .setBoilerTempCall
                                                                          .call(
                                                                        targetTemp:
                                                                            _model.setBoilertempValue,
                                                                        deviceId:
                                                                            widget.deviceId,
                                                                        token: FFAppState()
                                                                            .userToken,
                                                                      );

                                                                      _shouldSetState =
                                                                          true;
                                                                      if ((_model
                                                                              .apiResultdr0
                                                                              ?.succeeded ??
                                                                          true)) {
                                                                        _model.setBoilerTemp =
                                                                            functions.intToString(_model.setBoilertempValue);
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        safeSetState(
                                                                            () {});
                                                                      }

                                                                      if (_shouldSetState)
                                                                        safeSetState(
                                                                            () {});
                                                                      return;
                                                                    } else {
                                                                      if (_shouldSetState)
                                                                        safeSetState(
                                                                            () {});
                                                                      return;
                                                                    }

                                                                    if (_shouldSetState)
                                                                      safeSetState(
                                                                          () {});
                                                                  },
                                                                  stepSize: 1,
                                                                  minimum:
                                                                      valueOrDefault<
                                                                          int>(
                                                                    functions.stringToInt(
                                                                        valueOrDefault<
                                                                            String>(
                                                                      getJsonField(
                                                                        FFAppState()
                                                                            .masterConfigJson,
                                                                        r'''$.operating_modes.minimum_boiler_temperature''',
                                                                      )?.toString(),
                                                                      '0',
                                                                    )),
                                                                    0,
                                                                  ),
                                                                  maximum:
                                                                      valueOrDefault<
                                                                          int>(
                                                                    functions.stringToInt(
                                                                        valueOrDefault<
                                                                            String>(
                                                                      getJsonField(
                                                                        FFAppState()
                                                                            .masterConfigJson,
                                                                        r'''$.operating_modes.maximum_boiler_temperature''',
                                                                      )?.toString(),
                                                                      '0',
                                                                    )),
                                                                    0,
                                                                  ),
                                                                  contentPadding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          12.0,
                                                                          0.0),
                                                                ),
                                                              ),
                                                            ),
                                                          if (_model
                                                                  .selectedTab ==
                                                              2)
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Material(
                                                                color: Colors
                                                                    .transparent,
                                                                child:
                                                                    Container(
                                                                  width: 200.0,
                                                                  height: 40.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    shape: BoxShape
                                                                        .rectangle,
                                                                  ),
                                                                  child:
                                                                      FlutterFlowCountController(
                                                                    decrementIconBuilder:
                                                                        (enabled) =>
                                                                            Icon(
                                                                      Icons
                                                                          .remove_rounded,
                                                                      color: enabled
                                                                          ? FlutterFlowTheme.of(context)
                                                                              .secondaryText
                                                                          : FlutterFlowTheme.of(context)
                                                                              .primaryBackground,
                                                                      size:
                                                                          35.0,
                                                                    ),
                                                                    incrementIconBuilder:
                                                                        (enabled) =>
                                                                            Icon(
                                                                      Icons
                                                                          .add_rounded,
                                                                      color: enabled
                                                                          ? FlutterFlowTheme.of(context)
                                                                              .secondaryText
                                                                          : FlutterFlowTheme.of(context)
                                                                              .primaryBackground,
                                                                      size:
                                                                          35.0,
                                                                    ),
                                                                    countBuilder:
                                                                        (count) =>
                                                                            Text(
                                                                      count
                                                                          .toString(),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .override(
                                                                            fontFamily:
                                                                                'GothamPRO Narrow',
                                                                            fontSize:
                                                                                30.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                    count: _model
                                                                            .setDHWtempValue ??=
                                                                        valueOrDefault<
                                                                            int>(
                                                                      functions.stringToInt(
                                                                          _model
                                                                              .setDHWTemp),
                                                                      20,
                                                                    ),
                                                                    updateCount:
                                                                        (count) async {
                                                                      safeSetState(() =>
                                                                          _model.setDHWtempValue =
                                                                              count);
                                                                      var _shouldSetState =
                                                                          false;
                                                                      _model.tempBuffer =
                                                                          _model
                                                                              .setDHWtempValue!;
                                                                      safeSetState(
                                                                          () {});
                                                                      await Future
                                                                          .delayed(
                                                                        Duration(
                                                                          milliseconds:
                                                                              2000,
                                                                        ),
                                                                      );
                                                                      if (_model
                                                                              .setDHWtempValue ==
                                                                          _model
                                                                              .tempBuffer) {
                                                                        _model.apiResulDHW = await HomeScreenGroup
                                                                            .setDHWTempCall
                                                                            .call(
                                                                          deviceId:
                                                                              widget.deviceId,
                                                                          token:
                                                                              FFAppState().userToken,
                                                                          targetTemp:
                                                                              _model.setDHWtempValue,
                                                                        );

                                                                        _shouldSetState =
                                                                            true;
                                                                        if ((_model.apiResulDHW?.succeeded ??
                                                                            true)) {
                                                                          _model.setBoilerTemp =
                                                                              functions.intToString(_model.setBoilertempValue);
                                                                          safeSetState(
                                                                              () {});
                                                                        } else {
                                                                          safeSetState(
                                                                              () {});
                                                                        }

                                                                        if (_shouldSetState)
                                                                          safeSetState(
                                                                              () {});
                                                                        return;
                                                                      } else {
                                                                        if (_shouldSetState)
                                                                          safeSetState(
                                                                              () {});
                                                                        return;
                                                                      }

                                                                      if (_shouldSetState)
                                                                        safeSetState(
                                                                            () {});
                                                                    },
                                                                    stepSize: 1,
                                                                    contentPadding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Stack(
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              if (_model
                                                                      .selectedTab ==
                                                                  1)
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    '${valueOrDefault<String>(
                                                                      getJsonField(
                                                                        FFAppState()
                                                                            .masterConfigJson,
                                                                        r'''$.operating_modes.minimum_boiler_temperature''',
                                                                      )?.toString(),
                                                                      '0',
                                                                    )} °C',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'GothamPRO Narrow',
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .selectedTab ==
                                                                  1)
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      LinearPercentIndicator(
                                                                    percent:
                                                                        valueOrDefault<
                                                                            double>(
                                                                      (int minBoil,
                                                                              int curBoil,
                                                                              int setBoil) {
                                                                        return ((setBoil ?? 0) <= (minBoil ?? 0))
                                                                            ? 0.0
                                                                            : ((curBoil ?? 0) <= (minBoil ?? 0)
                                                                                ? 0.0
                                                                                : ((curBoil ?? 0) >= (setBoil ?? 0) ? 1.0 : ((curBoil ?? 0) - (minBoil ?? 0)) / ((setBoil ?? 0) - (minBoil ?? 0))));
                                                                      }(
                                                                          functions.stringToInt(getJsonField(
                                                                            FFAppState().masterConfigJson,
                                                                            r'''$.operating_modes.minimum_boiler_temperature''',
                                                                          ).toString()),
                                                                          functions.stringToInt(_model.currentBoilerTemp),
                                                                          _model.setBoilertempValue!),
                                                                      1.0,
                                                                    ),
                                                                    width:
                                                                        200.0,
                                                                    lineHeight:
                                                                        32.0,
                                                                    animation:
                                                                        true,
                                                                    animateFromLastPercent:
                                                                        true,
                                                                    progressColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    backgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                    center:
                                                                        Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        '${_model.currentBoilerTemp} °C',
                                                                        '0',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .override(
                                                                            fontFamily:
                                                                                'GothamPRO Narrow',
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                    barRadius: Radius
                                                                        .circular(
                                                                            8.0),
                                                                    padding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .selectedTab ==
                                                                  1)
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          5.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    '${valueOrDefault<String>(
                                                                      getJsonField(
                                                                        FFAppState()
                                                                            .masterConfigJson,
                                                                        r'''$.operating_modes.maximum_boiler_temperature''',
                                                                      )?.toString(),
                                                                      '0',
                                                                    )} °C',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'GothamPRO Narrow',
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              if (_model
                                                                      .selectedTab ==
                                                                  2)
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          5.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    '30 °C',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'GothamPRO Narrow',
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .selectedTab ==
                                                                  2)
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      LinearPercentIndicator(
                                                                    percent:
                                                                        valueOrDefault<
                                                                            double>(
                                                                      (int minDHW,
                                                                              int
                                                                                  maxDHW,
                                                                              int
                                                                                  curDHW,
                                                                              int
                                                                                  setDHW) {
                                                                        return ((setDHW ?? 0) <= (minDHW ?? 0))
                                                                            ? 0.0
                                                                            : ((curDHW ?? 0) <= (minDHW ?? 0)
                                                                                ? 0.0
                                                                                : ((curDHW ?? 0) >= (setDHW ?? 0) ? 1.0 : ((curDHW ?? 0) - (minDHW ?? 0)) / ((setDHW ?? 0) - (minDHW ?? 0))));
                                                                      }(
                                                                          30,
                                                                          80,
                                                                          valueOrDefault<
                                                                              int>(
                                                                            functions.stringToInt(_model.currentDHWtemp),
                                                                            0,
                                                                          ),
                                                                          _model
                                                                              .setDHWtempValue!),
                                                                      1.0,
                                                                    ),
                                                                    width:
                                                                        200.0,
                                                                    lineHeight:
                                                                        32.0,
                                                                    animation:
                                                                        true,
                                                                    animateFromLastPercent:
                                                                        true,
                                                                    progressColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    backgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                    center:
                                                                        Text(
                                                                      '${valueOrDefault<String>(
                                                                        functions
                                                                            .validateSensorData(_model.currentDHWtemp),
                                                                        '0',
                                                                      )} °C',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .override(
                                                                            fontFamily:
                                                                                'GothamPRO Narrow',
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                    barRadius: Radius
                                                                        .circular(
                                                                            8.0),
                                                                    padding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .selectedTab ==
                                                                  2)
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          5.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    '80 °C',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'GothamPRO Narrow',
                                                                          letterSpacing:
                                                                              0.0,
                                                                        ),
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -0.82, 1.31),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    5.0,
                                                                    0.0,
                                                                    5.0),
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            functions.getModeName(
                                                                _model.eMode,
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .languageCode),
                                                            '0',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  5.0),
                                                      child: FFButtonWidget(
                                                        onPressed: () async {
                                                          if (functions
                                                                  .stringToInt(
                                                                      _model
                                                                          .eMode) >
                                                              1) {
                                                            _model.boilerState =
                                                                1;
                                                            safeSetState(() {});
                                                          } else {
                                                            _model.boilerState =
                                                                0;
                                                            safeSetState(() {});
                                                          }

                                                          _model.apiResult7gu =
                                                              await HomeScreenGroup
                                                                  .startStopBoilerCall
                                                                  .call(
                                                            deviceId: widget
                                                                .deviceId,
                                                            token: FFAppState()
                                                                .userToken,
                                                            stateValue: _model
                                                                .boilerState,
                                                          );

                                                          if ((_model
                                                                  .apiResult7gu
                                                                  ?.succeeded ??
                                                              true)) {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Success',
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        1000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .success,
                                                              ),
                                                            );
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Error',
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        1000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                              ),
                                                            );
                                                          }

                                                          safeSetState(() {});
                                                        },
                                                        text: functions.stringToInt(
                                                                    _model
                                                                        .eMode) >
                                                                1
                                                            ? 'STOP'
                                                            : 'START',
                                                        icon: FaIcon(
                                                          FontAwesomeIcons
                                                              .powerOff,
                                                          size: 15.0,
                                                        ),
                                                        options:
                                                            FFButtonOptions(
                                                          height: 50.0,
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      16.0,
                                                                      0.0,
                                                                      16.0,
                                                                      0.0),
                                                          iconPadding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          color: valueOrDefault<
                                                              Color>(
                                                            functions.stringToInt(
                                                                        _model
                                                                            .eMode) >
                                                                    1
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : Color(
                                                                    0xFF39D2C0),
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                          ),
                                                          textStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    fontFamily:
                                                                        'GothamPRO Narrow',
                                                                    color: Colors
                                                                        .white,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                          elevation: 5.0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      54.0),
                                                        ),
                                                      ),
                                                    ),
                                                    if (functions.stringToInt(
                                                            _model.eAlarm) >
                                                        0)
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Text(
                                                            valueOrDefault<
                                                                String>(
                                                              functions.getAlarmName(
                                                                  _model.eAlarm,
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .languageCode),
                                                              '0',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'GothamPRO Narrow',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                          ),
                                                          FlutterFlowIconButton(
                                                            borderRadius: 8.0,
                                                            buttonSize: 40.0,
                                                            icon: Icon(
                                                              Icons
                                                                  .refresh_sharp,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            onPressed: () {
                                                              print(
                                                                  'IconButton pressed ...');
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Divider(
                                              thickness: 2.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Flexible(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                20.0, 0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      5.0),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '2c7jtt9s' /* Power Level */,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'GothamPRO Narrow',
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                        ),
                                                        Material(
                                                          color: Colors
                                                              .transparent,
                                                          child: Container(
                                                            width: 120.0,
                                                            height: 40.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              shape: BoxShape
                                                                  .rectangle,
                                                            ),
                                                            child:
                                                                FlutterFlowCountController(
                                                              decrementIconBuilder:
                                                                  (enabled) =>
                                                                      Icon(
                                                                Icons
                                                                    .remove_rounded,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryBackground,
                                                                size: 24.0,
                                                              ),
                                                              incrementIconBuilder:
                                                                  (enabled) =>
                                                                      Icon(
                                                                Icons
                                                                    .add_rounded,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryBackground,
                                                                size: 24.0,
                                                              ),
                                                              countBuilder:
                                                                  (count) =>
                                                                      Text(
                                                                count
                                                                    .toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                              count: _model
                                                                      .countControllerValue1 ??=
                                                                  valueOrDefault<
                                                                      int>(
                                                                int.parse(
                                                                    valueOrDefault<
                                                                        String>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                      _model
                                                                          .pwrLvlFuelPriority
                                                                          .toList(),
                                                                      'c_pwr_lvl'),
                                                                  '0',
                                                                )),
                                                                0,
                                                              ),
                                                              updateCount:
                                                                  (count) async {
                                                                safeSetState(() =>
                                                                    _model.countControllerValue1 =
                                                                        count);
                                                                _model.apiResulto3d =
                                                                    await HomeScreenGroup
                                                                        .setPowerLevelCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level: _model
                                                                      .countControllerValue1,
                                                                );

                                                                if ((_model
                                                                        .apiResulto3d
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              stepSize: 1,
                                                              minimum: 1,
                                                              maximum: 7,
                                                              contentPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          12.0,
                                                                          0.0),
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          valueOrDefault<
                                                              String>(
                                                            '${valueOrDefault<String>(
                                                              ((getJsonField(
                                                                                FFAppState().masterConfigJson,
                                                                                r'''$.fuel.maximum_power''',
                                                                              ) -
                                                                              functions.stringToInt(getJsonField(
                                                                                FFAppState().masterConfigJson,
                                                                                r'''$.fuel.minimum_power''',
                                                                              ).toString())) /
                                                                          7 *
                                                                          (_model.countControllerValue1!) +
                                                                      functions.stringToInt(getJsonField(
                                                                        FFAppState()
                                                                            .masterConfigJson,
                                                                        r'''$.fuel.minimum_power''',
                                                                      ).toString()))
                                                                  .toStringAsFixed(1),
                                                              '0',
                                                            )} kW',
                                                            '--',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(20.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      5.0),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'tdnvxhms' /* DHW Hysteresis */,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'GothamPRO Narrow',
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                        ),
                                                        Material(
                                                          color: Colors
                                                              .transparent,
                                                          child: Container(
                                                            width: 120.0,
                                                            height: 40.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              shape: BoxShape
                                                                  .rectangle,
                                                            ),
                                                            child:
                                                                FlutterFlowCountController(
                                                              decrementIconBuilder:
                                                                  (enabled) =>
                                                                      Icon(
                                                                Icons
                                                                    .remove_rounded,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryBackground,
                                                                size: 24.0,
                                                              ),
                                                              incrementIconBuilder:
                                                                  (enabled) =>
                                                                      Icon(
                                                                Icons
                                                                    .add_rounded,
                                                                color: enabled
                                                                    ? FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText
                                                                    : FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryBackground,
                                                                size: 24.0,
                                                              ),
                                                              countBuilder:
                                                                  (count) =>
                                                                      Text(
                                                                count
                                                                    .toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                              count: _model
                                                                      .countControllerValue2 ??=
                                                                  valueOrDefault<
                                                                      int>(
                                                                int.parse(
                                                                    valueOrDefault<
                                                                        String>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                      _model
                                                                          .pwrLvlFuelPriority
                                                                          .toList(),
                                                                      'c_dhw_hyst'),
                                                                  '0',
                                                                )),
                                                                0,
                                                              ),
                                                              updateCount:
                                                                  (count) async {
                                                                safeSetState(() =>
                                                                    _model.countControllerValue2 =
                                                                        count);
                                                                _model.apiResult17g =
                                                                    await HomeScreenGroup
                                                                        .setDHWHystCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level: _model
                                                                      .countControllerValue2,
                                                                );

                                                                if ((_model
                                                                        .apiResult17g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              stepSize: 1,
                                                              minimum: 1,
                                                              maximum: 20,
                                                              contentPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          12.0,
                                                                          0.0,
                                                                          12.0,
                                                                          0.0),
                                                            ),
                                                          ),
                                                        ),
                                                        Opacity(
                                                          opacity: 0.0,
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'kemjlsk8' /* Hello World */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'GothamPRO Narrow',
                                                                  letterSpacing:
                                                                      0.0,
                                                                ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Divider(
                                              thickness: 2.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 20.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    5.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'puvvtbyc' /* Season */,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        4.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.omState =
                                                                    1;
                                                                safeSetState(
                                                                    () {});
                                                                _model.apiResult18g =
                                                                    await HomeScreenGroup
                                                                        .setPriorityCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level:
                                                                      'winter',
                                                                );

                                                                if ((_model
                                                                        .apiResult18g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'jyrzeutb' /* Winter */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                              _model.pwrLvlFuelPriority
                                                                                  .toList(),
                                                                              'c_priority') ==
                                                                          'winter'
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_priority') ==
                                                                                'winter'
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        2.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.omState =
                                                                    2;
                                                                safeSetState(
                                                                    () {});
                                                                _model.apiResult19g =
                                                                    await HomeScreenGroup
                                                                        .setPriorityCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level:
                                                                      'summer',
                                                                );

                                                                if ((_model
                                                                        .apiResult19g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'iez9c5ah' /* Summer */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                              _model.pwrLvlFuelPriority
                                                                                  .toList(),
                                                                              'c_priority') ==
                                                                          'summer'
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_priority') ==
                                                                                'summer'
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 0.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    5.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'dnm3s7dc' /* DHW Disinfection */,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        4.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.apiResult20g =
                                                                    await HomeScreenGroup
                                                                        .setDisinfectionCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level: 1,
                                                                );

                                                                if ((_model
                                                                        .apiResult20g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'j94bpn4z' /* ON */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.stringToInt(valueOrDefault<
                                                                              String>(
                                                                            functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(),
                                                                                'c_dhw_desinfection'),
                                                                            '0',
                                                                          )) ==
                                                                          1
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.stringToInt(valueOrDefault<String>(
                                                                                  functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_dhw_desinfection'),
                                                                                  '0',
                                                                                )) ==
                                                                                1
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                      ),
                                                                      fontSize:
                                                                          14.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        4.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.apiResult21g =
                                                                    await HomeScreenGroup
                                                                        .setDisinfectionCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level: 0,
                                                                );

                                                                if ((_model
                                                                        .apiResult21g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'ne0ad21r' /* OFF */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.stringToInt(valueOrDefault<
                                                                              String>(
                                                                            functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(),
                                                                                'c_dhw_desinfection'),
                                                                            '0',
                                                                          )) ==
                                                                          0
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.stringToInt(valueOrDefault<String>(
                                                                                  functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_dhw_desinfection'),
                                                                                  '0',
                                                                                )) ==
                                                                                0
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                      ),
                                                                      fontSize:
                                                                          14.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Divider(
                                              thickness: 2.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 10.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    5.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'em1f4oay' /* Fuel Type */,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'GothamPRO Narrow',
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        4.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.apiResult22g =
                                                                    await HomeScreenGroup
                                                                        .setFuelCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level:
                                                                      'Pellet 1',
                                                                );

                                                                if ((_model
                                                                        .apiResult22g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'eabe5c5x' /* Pellet 1 */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                              _model.pwrLvlFuelPriority
                                                                                  .toList(),
                                                                              'c_fuel') ==
                                                                          'Pellet 1'
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_fuel') ==
                                                                                'Pellet 1'
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        4.0,
                                                                        0.0,
                                                                        4.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.apiResult23g =
                                                                    await HomeScreenGroup
                                                                        .setFuelCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level:
                                                                      'Pellet 2',
                                                                );

                                                                if ((_model
                                                                        .apiResult23g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'riponbaz' /* Pellet 2 */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                              _model.pwrLvlFuelPriority
                                                                                  .toList(),
                                                                              'c_fuel') ==
                                                                          'Pellet 2'
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_fuel') ==
                                                                                'Pellet 2'
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        4.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                _model.apiResult24g =
                                                                    await HomeScreenGroup
                                                                        .setFuelCall
                                                                        .call(
                                                                  deviceId: widget
                                                                      .deviceId,
                                                                  token: FFAppState()
                                                                      .userToken,
                                                                  level: 'WOOD',
                                                                );

                                                                if ((_model
                                                                        .apiResult24g
                                                                        ?.succeeded ??
                                                                    true)) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Success',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .success,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    SnackBar(
                                                                      content:
                                                                          Text(
                                                                        'Error',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                        ),
                                                                      ),
                                                                      duration: Duration(
                                                                          milliseconds:
                                                                              1000),
                                                                      backgroundColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .error,
                                                                    ),
                                                                  );
                                                                }

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                '5w1foheg' /* Wood */,
                                                              ),
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 30.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  functions.getPwrLvlPriorityFuelValue(
                                                                              _model.pwrLvlFuelPriority
                                                                                  .toList(),
                                                                              'c_fuel') ==
                                                                          'WOOD'
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          'GothamPRO Narrow',
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.getPwrLvlPriorityFuelValue(_model.pwrLvlFuelPriority.toList(), 'c_fuel') ==
                                                                                'WOOD'
                                                                            ? FlutterFlowTheme.of(context).primaryText
                                                                            : FlutterFlowTheme.of(context).secondaryText,
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                return Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.0,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: Image.asset(
                                        'assets/images/120.jpg',
                                      ).image,
                                    ),
                                  ),
                                  child: CircularPercentIndicator(
                                    percent: 1.0,
                                    radius: 75.0,
                                    lineWidth: 12.0,
                                    animation: true,
                                    animateFromLastPercent: true,
                                    progressColor:
                                        FlutterFlowTheme.of(context).primary,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent4,
                                    center: Text(
                                      FFLocalizations.of(context).getText(
                                        'ja43vngm' /* 100% */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            fontFamily: 'GothamPRO Narrow',
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        if (!widget.isActive!)
                          Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 1.0,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: Image.asset(
                                  'assets/images/120.jpg',
                                ).image,
                              ),
                            ),
                            child: Icon(
                              Icons.wifi_off,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 70.0,
                            ),
                          ),
                      ],
                    ),
                    Stack(
                      children: [
                        if (widget.isActive ?? true)
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: Image.asset(
                                        'assets/images/120.jpg',
                                      ).image,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        15.0, 25.0, 15.0, 0.0),
                                    child: ExpandableNotifier(
                                      controller:
                                          _model.expandableExpandableController,
                                      child: ExpandablePanel(
                                        header: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 10.0),
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              'n8s1sbzr' /* General parameters */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .titleLarge
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  color: Colors.black,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ),
                                        collapsed: Container(),
                                        expanded: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'cm0qm4ue' /* BOILER SET TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.setBoilerTemp,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'cw0w7uhj' /* CURRENT BOILER TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions.validateSensorData(
                                                          _model
                                                              .currentBoilerTemp),
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLarge
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '6xwqw9yz' /* DHW SET TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.setDHWTemp,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'rvwc5e6z' /* CURRENT DHW TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions.validateSensorData(
                                                          _model
                                                              .currentDHWtemp),
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '3xjktegw' /* STOKER TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .validateSensorData(
                                                              _model
                                                                  .stokerTemp),
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'i2j35bnr' /* PHOTO SENSOR */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .validateSensorData(
                                                              _model
                                                                  .photoSensor),
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '3ol2kled' /* FLUE GAS TEMPERATURE, °C */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .validateSensorData(
                                                              valueOrDefault<
                                                                  String>(
                                                        functions
                                                            .validateSensorData(
                                                                _model
                                                                    .flueGasTemp),
                                                        '--',
                                                      )),
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '9kb6sccz' /* FAN 1, % */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.fan1,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'qfozgoxj' /* FAN 2, % */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.fan2,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'dts0jqpi' /* FUEL CONSUMPTION, kg/h */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.consumption,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'tifeohw2' /* CURRENT POWER, kW */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.currentPower,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'qgsi0cnd' /* WIFI SIGNAL */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.wifi,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'omxgasv1' /* RUN TIME, hh */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.runtime,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 5.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'vaa5s7q9' /* NUMBER OF IGNITIONS */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          color:
                                                              Color(0x8A000000),
                                                          letterSpacing: 0.0,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      _model.numberIgnitions,
                                                      '--',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'GothamPRO Narrow',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        theme: ExpandableThemeData(
                                          tapHeaderToExpand: false,
                                          tapBodyToExpand: false,
                                          tapBodyToCollapse: false,
                                          headerAlignment:
                                              ExpandablePanelHeaderAlignment
                                                  .center,
                                          hasIcon: false,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        if (!widget.isActive!)
                          Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 1.0,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: Image.asset(
                                  'assets/images/120.jpg',
                                ).image,
                              ),
                            ),
                            child: Icon(
                              Icons.wifi_off,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 70.0,
                            ),
                          ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: FlutterFlowWebView(
                              content:
                                  'https://rc.oxi.ua/dashboard/0d0cac70-ec18-11f0-b142-53174ffa6334?embedded=true&accessToken=${FFAppState().userToken}&state=${functions.generateDashboardState(widget.deviceId!, 'OXIbcc168')}',
                              bypass: false,
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: MediaQuery.sizeOf(context).height * 1.0,
                              verticalScroll: false,
                              horizontalScroll: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: FlutterFlowWebView(
                              content:
                                  'https://rc.oxi.ua/dashboard/91364840-f3fb-11f0-b4a8-97fccdbf2a40?embedded=true&accessToken=${FFAppState().userToken}&state=${functions.generateDashboardState(widget.deviceId!, 'OXIbcc168')}',
                              bypass: false,
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: MediaQuery.sizeOf(context).height * 1.0,
                              verticalScroll: false,
                              horizontalScroll: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: FlutterFlowWebView(
                              content:
                                  'https://rc.oxi.ua/dashboard/c99f0f60-f3ff-11f0-b4a8-97fccdbf2a40?embedded=true&accessToken=${FFAppState().userToken}&state=${functions.generateDashboardState(widget.deviceId!, 'OXIbcc168')}',
                              bypass: false,
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: MediaQuery.sizeOf(context).height * 1.0,
                              verticalScroll: false,
                              horizontalScroll: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(),
                      child: Stack(
                        children: [
                          if (FFAppState().serviceRights ||
                              (FFAppState().CustomerAuthority ==
                                  'TENENT_ADMIN'))
                            Container(
                              decoration: BoxDecoration(),
                              child: wrapWithModel(
                                model: _model.serviceSettingsModel,
                                updateCallback: () => safeSetState(() {}),
                                child: ServiceSettingsWidget(
                                  deviceId: widget.deviceId!,
                                  token: FFAppState().userToken,
                                  isLoading: true,
                                ),
                              ),
                            ),
                          if (!widget.isActive!)
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: MediaQuery.sizeOf(context).height * 1.0,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/120.jpg',
                                  ).image,
                                ),
                              ),
                              child: Icon(
                                Icons.wifi_off,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 70.0,
                              ),
                            ),
                          if (FFAppState().CustomerAuthority == 'TENANT_ADMIN'
                              ? false
                              : !FFAppState().serviceRights)
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: MediaQuery.sizeOf(context).height * 1.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/120.jpg',
                                  ).image,
                                ),
                              ),
                              child: Icon(
                                Icons.lock_person_sharp,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 70.0,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment(0.0, 0),
                child: FlutterFlowButtonTabBar(
                  useToggleButtonStyle: false,
                  labelStyle: FlutterFlowTheme.of(context).titleMedium.override(
                        fontFamily: 'GothamPRO Narrow',
                        letterSpacing: 0.0,
                      ),
                  unselectedLabelStyle:
                      FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'GothamPRO Narrow',
                            letterSpacing: 0.0,
                          ),
                  labelColor: FlutterFlowTheme.of(context).primaryText,
                  unselectedLabelColor:
                      FlutterFlowTheme.of(context).secondaryText,
                  backgroundColor: FlutterFlowTheme.of(context).primary,
                  borderColor: FlutterFlowTheme.of(context).primary,
                  borderWidth: 2.0,
                  borderRadius: 8.0,
                  elevation: 0.0,
                  buttonMargin:
                      EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 2.0, 0.0),
                  tabs: [
                    Tab(
                      icon: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                    Tab(
                      icon: Icon(
                        Icons.info_outline,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                    Tab(
                      icon: Icon(
                        Icons.ssid_chart,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                    Tab(
                      icon: Icon(
                        Icons.receipt,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                    Tab(
                      icon: Icon(
                        Icons.bar_chart,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                    Tab(
                      text: FFLocalizations.of(context).getText(
                        'nia23uvj' /*  */,
                      ),
                      icon: Icon(
                        Icons.miscellaneous_services_sharp,
                        size: 35.0,
                      ),
                      iconMargin:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 15.0),
                    ),
                  ],
                  controller: _model.tabBarController,
                  onTap: (i) async {
                    [
                      () async {
                        if (widget.isActive!) {
                          _model.activeTabIndex = 1;
                          safeSetState(() {});
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                functions.getDeviceNotActiveMessage(
                                    FFLocalizations.of(context).languageCode),
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).error,
                            ),
                          );
                        }
                      },
                      () async {
                        if (widget.isActive!) {
                          _model.activeTabIndex = 1;
                          safeSetState(() {});
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                functions.getDeviceNotActiveMessage(
                                    FFLocalizations.of(context).languageCode),
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).error,
                            ),
                          );
                        }
                      },
                      () async {
                        _model.activeTabIndex = 3;
                        safeSetState(() {});
                      },
                      () async {
                        _model.activeTabIndex = 4;
                        safeSetState(() {});
                      },
                      () async {
                        if (widget.isActive!) {
                          _model.activeTabIndex = 5;
                          _model.isSettingsComponentVisible =
                              FFAppState().serviceRights;
                          safeSetState(() {});
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Device is not active!',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).error,
                            ),
                          );
                        }
                      },
                      () async {
                        if (widget.isActive!) {
                          _model.activeTabIndex = 6;
                          _model.isSettingsComponentVisible =
                              FFAppState().serviceRights;
                          safeSetState(() {});
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                functions.getDeviceNotActiveMessage(
                                    FFLocalizations.of(context).languageCode),
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).error,
                            ),
                          );
                        }
                      }
                    ][i]();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
