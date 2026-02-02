import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'service_settings_widget.dart' show ServiceSettingsWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class ServiceSettingsModel extends FlutterFlowModel<ServiceSettingsWidget> {
  ///  Local state fields for this component.

  dynamic configJson;

  int? mixTargetTemp = 0;

  int? mixHyst;

  ///  State fields for stateful widgets in this component.

  // State field(s) for EQUIPMENT widget.
  late ExpandableController equipmentExpandableController;

  // State field(s) for heatCarrier widget.
  String? heatCarrierValue;
  FormFieldController<String>? heatCarrierValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in heatCarrier widget.
  dynamic updatedJson100;
  // State field(s) for t1Type widget.
  String? t1TypeValue;
  FormFieldController<String>? t1TypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in t1Type widget.
  dynamic updatedJson101;
  // State field(s) for t2Type widget.
  String? t2TypeValue;
  FormFieldController<String>? t2TypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in t2Type widget.
  dynamic updatedJson102;
  // State field(s) for stokerType widget.
  String? stokerTypeValue;
  FormFieldController<String>? stokerTypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in stokerType widget.
  dynamic updatedJson106;
  // State field(s) for t3Function widget.
  String? t3FunctionValue;
  FormFieldController<String>? t3FunctionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in t3Function widget.
  dynamic updatedJson103;
  // State field(s) for photoSens widget.
  String? photoSensValue;
  FormFieldController<String>? photoSensValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in photoSens widget.
  dynamic updatedJson104;
  // State field(s) for t5Type widget.
  String? t5TypeValue;
  FormFieldController<String>? t5TypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in t5Type widget.
  dynamic updatedJson105;
  // State field(s) for out2Function widget.
  String? out2FunctionValue;
  FormFieldController<String>? out2FunctionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in out2Function widget.
  dynamic updatedJson107;
  // State field(s) for dhwIncr widget.
  FocusNode? dhwIncrFocusNode;
  TextEditingController? dhwIncrTextController;
  String? Function(BuildContext, String?)? dhwIncrTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in dhwIncr widget.
  dynamic updatedJson108;
  // State field(s) for dhwHeatTime widget.
  FocusNode? dhwHeatTimeFocusNode;
  TextEditingController? dhwHeatTimeTextController;
  String? Function(BuildContext, String?)? dhwHeatTimeTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in dhwHeatTime widget.
  dynamic updatedJson109;
  // State field(s) for dhwDisinfTemp widget.
  FocusNode? dhwDisinfTempFocusNode;
  TextEditingController? dhwDisinfTempTextController;
  String? Function(BuildContext, String?)? dhwDisinfTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in dhwDisinfTemp widget.
  dynamic updatedJson110;
  // State field(s) for pump2Temp widget.
  FocusNode? pump2TempFocusNode;
  TextEditingController? pump2TempTextController;
  String? Function(BuildContext, String?)? pump2TempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in pump2Temp widget.
  dynamic updatedJson111;
  // State field(s) for pump2antifreez widget.
  String? pump2antifreezValue;
  FormFieldController<String>? pump2antifreezValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in pump2antifreez widget.
  dynamic updatedJson112;
  // State field(s) for pump2AntiTemp widget.
  FocusNode? pump2AntiTempFocusNode;
  TextEditingController? pump2AntiTempTextController;
  String? Function(BuildContext, String?)? pump2AntiTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in pump2AntiTemp widget.
  dynamic updatedJson113;
  // State field(s) for out2Inversion widget.
  String? out2InversionValue;
  FormFieldController<String>? out2InversionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in out2Inversion widget.
  dynamic updatedJson114;
  // State field(s) for out6Function widget.
  String? out6FunctionValue;
  FormFieldController<String>? out6FunctionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in out6Function widget.
  dynamic updatedJson119;
  // State field(s) for rtFunction widget.
  String? rtFunctionValue;
  FormFieldController<String>? rtFunctionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in rtFunction widget.
  dynamic updatedJson115;
  // State field(s) for rtType widget.
  String? rtTypeValue;
  FormFieldController<String>? rtTypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in rtType widget.
  dynamic updatedJson116;
  // State field(s) for stbFunction widget.
  String? stbFunctionValue;
  FormFieldController<String>? stbFunctionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in stbFunction widget.
  dynamic updatedJson117;
  // State field(s) for stbType widget.
  String? stbTypeValue;
  FormFieldController<String>? stbTypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in stbType widget.
  dynamic updatedJson118;
  // State field(s) for valveControl widget.
  String? valveControlValue;
  FormFieldController<String>? valveControlValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveControl widget.
  dynamic updatedJson120;
  // State field(s) for valveType widget.
  String? valveTypeValue;
  FormFieldController<String>? valveTypeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveType widget.
  dynamic updatedJson121;
  // State field(s) for targetTemp widget.
  FocusNode? targetTempFocusNode;
  TextEditingController? targetTempTextController;
  String? Function(BuildContext, String?)? targetTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in targetTemp widget.
  dynamic updatedJson122;
  // State field(s) for valveRunTime widget.
  FocusNode? valveRunTimeFocusNode;
  TextEditingController? valveRunTimeTextController;
  String? Function(BuildContext, String?)? valveRunTimeTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveRunTime widget.
  dynamic updatedJson123;
  // State field(s) for valveBand widget.
  FocusNode? valveBandFocusNode;
  TextEditingController? valveBandTextController;
  String? Function(BuildContext, String?)? valveBandTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveBand widget.
  dynamic updatedJson124;
  // State field(s) for valveInterval widget.
  FocusNode? valveIntervalFocusNode;
  TextEditingController? valveIntervalTextController;
  String? Function(BuildContext, String?)? valveIntervalTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveInterval widget.
  dynamic updatedJson125;
  // Stores action output result for [Custom Action - updateJsonPath] action in IconButton widget.
  dynamic updatedJson129;
  // Stores action output result for [Custom Action - updateJsonPath] action in IconButton widget.
  dynamic updatedJson128;
  // State field(s) for valveHysteresis widget.
  FocusNode? valveHysteresisFocusNode;
  TextEditingController? valveHysteresisTextController;
  String? Function(BuildContext, String?)?
      valveHysteresisTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveHysteresis widget.
  dynamic updatedJson126;
  // State field(s) for valveInversion widget.
  String? valveInversionValue;
  FormFieldController<String>? valveInversionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in valveInversion widget.
  dynamic updatedJson127;
  // State field(s) for OPERATINGMODE widget.
  late ExpandableController operatingmodeExpandableController;

  // State field(s) for minTemp widget.
  FocusNode? minTempFocusNode;
  TextEditingController? minTempTextController;
  String? Function(BuildContext, String?)? minTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in minTemp widget.
  dynamic updatedJson8;
  // State field(s) for maxTemp widget.
  FocusNode? maxTempFocusNode;
  TextEditingController? maxTempTextController;
  String? Function(BuildContext, String?)? maxTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in maxTemp widget.
  dynamic updatedJson9;
  // State field(s) for emergTemp widget.
  FocusNode? emergTempFocusNode;
  TextEditingController? emergTempTextController;
  String? Function(BuildContext, String?)? emergTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in emergTemp widget.
  dynamic updatedJson10;
  // State field(s) for stokerTemp widget.
  FocusNode? stokerTempFocusNode;
  TextEditingController? stokerTempTextController;
  String? Function(BuildContext, String?)? stokerTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in stokerTemp widget.
  dynamic updatedJson11;
  // State field(s) for hystLow widget.
  FocusNode? hystLowFocusNode;
  TextEditingController? hystLowTextController;
  String? Function(BuildContext, String?)? hystLowTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in hystLow widget.
  dynamic updatedJson12;
  // State field(s) for hystUp widget.
  FocusNode? hystUpFocusNode;
  TextEditingController? hystUpTextController;
  String? Function(BuildContext, String?)? hystUpTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in hystUp widget.
  dynamic updatedJson13;
  // State field(s) for hystMod widget.
  FocusNode? hystModFocusNode;
  TextEditingController? hystModTextController;
  String? Function(BuildContext, String?)? hystModTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in hystMod widget.
  dynamic updatedJson14;
  // State field(s) for pumpTemp widget.
  FocusNode? pumpTempFocusNode;
  TextEditingController? pumpTempTextController;
  String? Function(BuildContext, String?)? pumpTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in pumpTemp widget.
  dynamic updatedJson15;
  // State field(s) for pumpMode widget.
  String? pumpModeValue;
  FormFieldController<String>? pumpModeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in pumpMode widget.
  dynamic updatedJson16;
  // State field(s) for freezeDrop widget.
  String? freezeDropValue;
  FormFieldController<String>? freezeDropValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in freezeDrop widget.
  dynamic updatedJson17;
  // State field(s) for freezeTemp widget.
  FocusNode? freezeTempFocusNode;
  TextEditingController? freezeTempTextController;
  String? Function(BuildContext, String?)? freezeTempTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in freezeTemp widget.
  dynamic updatedJson18;
  // State field(s) for FUEL widget.
  late ExpandableController fuelExpandableController;

  // State field(s) for augerRate widget.
  FocusNode? augerRateFocusNode;
  TextEditingController? augerRateTextController;
  String? Function(BuildContext, String?)? augerRateTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in augerRate widget.
  dynamic updatedJson1;
  // State field(s) for calorificValue widget.
  FocusNode? calorificValueFocusNode;
  TextEditingController? calorificValueTextController;
  String? Function(BuildContext, String?)?
      calorificValueTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in calorificValue widget.
  dynamic updatedJson2;
  // State field(s) for cycle widget.
  FocusNode? cycleFocusNode;
  TextEditingController? cycleTextController;
  String? Function(BuildContext, String?)? cycleTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in cycle widget.
  dynamic updatedJson3;
  // State field(s) for maxPower widget.
  FocusNode? maxPowerFocusNode;
  TextEditingController? maxPowerTextController;
  String? Function(BuildContext, String?)? maxPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in maxPower widget.
  dynamic updatedJson4;
  // State field(s) for minPower widget.
  FocusNode? minPowerFocusNode;
  TextEditingController? minPowerTextController;
  String? Function(BuildContext, String?)? minPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in minPower widget.
  dynamic updatedJson5;
  // State field(s) for firstDose widget.
  FocusNode? firstDoseFocusNode;
  TextEditingController? firstDoseTextController;
  String? Function(BuildContext, String?)? firstDoseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in firstDose widget.
  dynamic updatedJson6;
  // State field(s) for ignPower widget.
  FocusNode? ignPowerFocusNode;
  TextEditingController? ignPowerTextController;
  String? Function(BuildContext, String?)? ignPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignPower widget.
  dynamic updatedJson7;
  // State field(s) for AIR1 widget.
  late ExpandableController air1ExpandableController;

  // State field(s) for ignMode widget.
  String? ignModeValue;
  FormFieldController<String>? ignModeValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignMode widget.
  dynamic updatedJson20;
  // State field(s) for ignFix widget.
  FocusNode? ignFixFocusNode;
  TextEditingController? ignFixTextController;
  String? Function(BuildContext, String?)? ignFixTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignFix widget.
  dynamic updatedJson21;
  // State field(s) for ignMin widget.
  FocusNode? ignMinFocusNode;
  TextEditingController? ignMinTextController;
  String? Function(BuildContext, String?)? ignMinTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignMin widget.
  dynamic updatedJson22;
  // State field(s) for ignMax widget.
  FocusNode? ignMaxFocusNode;
  TextEditingController? ignMaxTextController;
  String? Function(BuildContext, String?)? ignMaxTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignMax widget.
  dynamic updatedJson23;
  // State field(s) for ignPeriod widget.
  FocusNode? ignPeriodFocusNode;
  TextEditingController? ignPeriodTextController;
  String? Function(BuildContext, String?)? ignPeriodTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in ignPeriod widget.
  dynamic updatedJson24;
  // State field(s) for air1MaxPower widget.
  FocusNode? air1MaxPowerFocusNode;
  TextEditingController? air1MaxPowerTextController;
  String? Function(BuildContext, String?)? air1MaxPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air1MaxPower widget.
  dynamic updatedJson25;
  // State field(s) for air1MinPower widget.
  FocusNode? air1MinPowerFocusNode;
  TextEditingController? air1MinPowerTextController;
  String? Function(BuildContext, String?)? air1MinPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air1MinPower widget.
  dynamic updatedJson26;
  // State field(s) for air1Moulation widget.
  FocusNode? air1MoulationFocusNode;
  TextEditingController? air1MoulationTextController;
  String? Function(BuildContext, String?)? air1MoulationTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air1Moulation widget.
  dynamic updatedJson27;
  // State field(s) for air1Exting widget.
  FocusNode? air1ExtingFocusNode;
  TextEditingController? air1ExtingTextController;
  String? Function(BuildContext, String?)? air1ExtingTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air1Exting widget.
  dynamic updatedJson28;
  // State field(s) for AIR2 widget.
  late ExpandableController air2ExpandableController;

  // State field(s) for air2Ign widget.
  FocusNode? air2IgnFocusNode;
  TextEditingController? air2IgnTextController;
  String? Function(BuildContext, String?)? air2IgnTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air2Ign widget.
  dynamic updatedJson31;
  // State field(s) for air2MaxPower widget.
  FocusNode? air2MaxPowerFocusNode;
  TextEditingController? air2MaxPowerTextController;
  String? Function(BuildContext, String?)? air2MaxPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air2MaxPower widget.
  dynamic updatedJson32;
  // State field(s) for air2MinPower widget.
  FocusNode? air2MinPowerFocusNode;
  TextEditingController? air2MinPowerTextController;
  String? Function(BuildContext, String?)? air2MinPowerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air2MinPower widget.
  dynamic updatedJson33;
  // State field(s) for air2Moulation widget.
  FocusNode? air2MoulationFocusNode;
  TextEditingController? air2MoulationTextController;
  String? Function(BuildContext, String?)? air2MoulationTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air2Moulation widget.
  dynamic updatedJson34;
  // State field(s) for air2Exting widget.
  FocusNode? air2ExtingFocusNode;
  TextEditingController? air2ExtingTextController;
  String? Function(BuildContext, String?)? air2ExtingTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in air2Exting widget.
  dynamic updatedJson35;
  // State field(s) for IGNITION widget.
  late ExpandableController ignitionExpandableController;

  // State field(s) for Threshhold widget.
  FocusNode? threshholdFocusNode;
  TextEditingController? threshholdTextController;
  String? Function(BuildContext, String?)? threshholdTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in Threshhold widget.
  dynamic updatedJson41;
  // State field(s) for coolingTime widget.
  FocusNode? coolingTimeFocusNode;
  TextEditingController? coolingTimeTextController;
  String? Function(BuildContext, String?)? coolingTimeTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in coolingTime widget.
  dynamic updatedJson42;
  // State field(s) for flameLoss widget.
  FocusNode? flameLossFocusNode;
  TextEditingController? flameLossTextController;
  String? Function(BuildContext, String?)? flameLossTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in flameLoss widget.
  dynamic updatedJson43;
  // State field(s) for PURGE widget.
  late ExpandableController purgeExpandableController;

  // State field(s) for purgePeriod widget.
  FocusNode? purgePeriodFocusNode;
  TextEditingController? purgePeriodTextController;
  String? Function(BuildContext, String?)? purgePeriodTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in purgePeriod widget.
  dynamic updatedJson51;
  // State field(s) for purgeDuration widget.
  FocusNode? purgeDurationFocusNode;
  TextEditingController? purgeDurationTextController;
  String? Function(BuildContext, String?)? purgeDurationTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in purgeDuration widget.
  dynamic updatedJson52;
  // State field(s) for purgeFan1 widget.
  FocusNode? purgeFan1FocusNode;
  TextEditingController? purgeFan1TextController;
  String? Function(BuildContext, String?)? purgeFan1TextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in purgeFan1 widget.
  dynamic updatedJson53;
  // State field(s) for purgeFan2 widget.
  FocusNode? purgeFan2FocusNode;
  TextEditingController? purgeFan2TextController;
  String? Function(BuildContext, String?)? purgeFan2TextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in purgeFan2 widget.
  dynamic updatedJson54;
  // State field(s) for purgeExh widget.
  FocusNode? purgeExhFocusNode;
  TextEditingController? purgeExhTextController;
  String? Function(BuildContext, String?)? purgeExhTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in purgeExh widget.
  dynamic updatedJson55;
  // State field(s) for CLEANING widget.
  late ExpandableController cleaningExpandableController;

  // State field(s) for cleanInvertion widget.
  String? cleanInvertionValue;
  FormFieldController<String>? cleanInvertionValueController;
  // Stores action output result for [Custom Action - updateJsonPath] action in cleanInvertion widget.
  dynamic updatedJson70;
  // State field(s) for stabMove widget.
  FocusNode? stabMoveFocusNode;
  TextEditingController? stabMoveTextController;
  String? Function(BuildContext, String?)? stabMoveTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in stabMove widget.
  dynamic updatedJson71;
  // State field(s) for stabPause widget.
  FocusNode? stabPauseFocusNode;
  TextEditingController? stabPauseTextController;
  String? Function(BuildContext, String?)? stabPauseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in stabPause widget.
  dynamic updatedJson72;
  // State field(s) for maxMove widget.
  FocusNode? maxMoveFocusNode;
  TextEditingController? maxMoveTextController;
  String? Function(BuildContext, String?)? maxMoveTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in maxMove widget.
  dynamic updatedJson73;
  // State field(s) for maxPause widget.
  FocusNode? maxPauseFocusNode;
  TextEditingController? maxPauseTextController;
  String? Function(BuildContext, String?)? maxPauseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in maxPause widget.
  dynamic updatedJson74;
  // State field(s) for modMove widget.
  FocusNode? modMoveFocusNode;
  TextEditingController? modMoveTextController;
  String? Function(BuildContext, String?)? modMoveTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in modMove widget.
  dynamic updatedJson75;
  // State field(s) for modPause widget.
  FocusNode? modPauseFocusNode;
  TextEditingController? modPauseTextController;
  String? Function(BuildContext, String?)? modPauseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in modPause widget.
  dynamic updatedJson76;
  // State field(s) for minMove widget.
  FocusNode? minMoveFocusNode;
  TextEditingController? minMoveTextController;
  String? Function(BuildContext, String?)? minMoveTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in minMove widget.
  dynamic updatedJson77;
  // State field(s) for minPause widget.
  FocusNode? minPauseFocusNode;
  TextEditingController? minPauseTextController;
  String? Function(BuildContext, String?)? minPauseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in minPause widget.
  dynamic updatedJson78;
  // State field(s) for extMove widget.
  FocusNode? extMoveFocusNode;
  TextEditingController? extMoveTextController;
  String? Function(BuildContext, String?)? extMoveTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in extMove widget.
  dynamic updatedJson79;
  // State field(s) for extPause widget.
  FocusNode? extPauseFocusNode;
  TextEditingController? extPauseTextController;
  String? Function(BuildContext, String?)? extPauseTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in extPause widget.
  dynamic updatedJson80;
  // State field(s) for CORRECTION widget.
  late ExpandableController correctionExpandableController;

  // State field(s) for corFlameSensor widget.
  FocusNode? corFlameSensorFocusNode;
  TextEditingController? corFlameSensorTextController;
  String? Function(BuildContext, String?)?
      corFlameSensorTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in corFlameSensor widget.
  dynamic updatedJson130;
  // State field(s) for corT1 widget.
  FocusNode? corT1FocusNode;
  TextEditingController? corT1TextController;
  String? Function(BuildContext, String?)? corT1TextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in corT1 widget.
  dynamic updatedJson131;
  // State field(s) for corT2 widget.
  FocusNode? corT2FocusNode;
  TextEditingController? corT2TextController;
  String? Function(BuildContext, String?)? corT2TextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in corT2 widget.
  dynamic updatedJson132;
  // State field(s) for corT3 widget.
  FocusNode? corT3FocusNode;
  TextEditingController? corT3TextController;
  String? Function(BuildContext, String?)? corT3TextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in corT3 widget.
  dynamic updatedJson133;
  // State field(s) for corStoker widget.
  FocusNode? corStokerFocusNode;
  TextEditingController? corStokerTextController;
  String? Function(BuildContext, String?)? corStokerTextControllerValidator;
  // Stores action output result for [Custom Action - updateJsonPath] action in corStoker widget.
  dynamic updatedJson134;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    equipmentExpandableController.dispose();
    dhwIncrFocusNode?.dispose();
    dhwIncrTextController?.dispose();

    dhwHeatTimeFocusNode?.dispose();
    dhwHeatTimeTextController?.dispose();

    dhwDisinfTempFocusNode?.dispose();
    dhwDisinfTempTextController?.dispose();

    pump2TempFocusNode?.dispose();
    pump2TempTextController?.dispose();

    pump2AntiTempFocusNode?.dispose();
    pump2AntiTempTextController?.dispose();

    targetTempFocusNode?.dispose();
    targetTempTextController?.dispose();

    valveRunTimeFocusNode?.dispose();
    valveRunTimeTextController?.dispose();

    valveBandFocusNode?.dispose();
    valveBandTextController?.dispose();

    valveIntervalFocusNode?.dispose();
    valveIntervalTextController?.dispose();

    valveHysteresisFocusNode?.dispose();
    valveHysteresisTextController?.dispose();

    operatingmodeExpandableController.dispose();
    minTempFocusNode?.dispose();
    minTempTextController?.dispose();

    maxTempFocusNode?.dispose();
    maxTempTextController?.dispose();

    emergTempFocusNode?.dispose();
    emergTempTextController?.dispose();

    stokerTempFocusNode?.dispose();
    stokerTempTextController?.dispose();

    hystLowFocusNode?.dispose();
    hystLowTextController?.dispose();

    hystUpFocusNode?.dispose();
    hystUpTextController?.dispose();

    hystModFocusNode?.dispose();
    hystModTextController?.dispose();

    pumpTempFocusNode?.dispose();
    pumpTempTextController?.dispose();

    freezeTempFocusNode?.dispose();
    freezeTempTextController?.dispose();

    fuelExpandableController.dispose();
    augerRateFocusNode?.dispose();
    augerRateTextController?.dispose();

    calorificValueFocusNode?.dispose();
    calorificValueTextController?.dispose();

    cycleFocusNode?.dispose();
    cycleTextController?.dispose();

    maxPowerFocusNode?.dispose();
    maxPowerTextController?.dispose();

    minPowerFocusNode?.dispose();
    minPowerTextController?.dispose();

    firstDoseFocusNode?.dispose();
    firstDoseTextController?.dispose();

    ignPowerFocusNode?.dispose();
    ignPowerTextController?.dispose();

    air1ExpandableController.dispose();
    ignFixFocusNode?.dispose();
    ignFixTextController?.dispose();

    ignMinFocusNode?.dispose();
    ignMinTextController?.dispose();

    ignMaxFocusNode?.dispose();
    ignMaxTextController?.dispose();

    ignPeriodFocusNode?.dispose();
    ignPeriodTextController?.dispose();

    air1MaxPowerFocusNode?.dispose();
    air1MaxPowerTextController?.dispose();

    air1MinPowerFocusNode?.dispose();
    air1MinPowerTextController?.dispose();

    air1MoulationFocusNode?.dispose();
    air1MoulationTextController?.dispose();

    air1ExtingFocusNode?.dispose();
    air1ExtingTextController?.dispose();

    air2ExpandableController.dispose();
    air2IgnFocusNode?.dispose();
    air2IgnTextController?.dispose();

    air2MaxPowerFocusNode?.dispose();
    air2MaxPowerTextController?.dispose();

    air2MinPowerFocusNode?.dispose();
    air2MinPowerTextController?.dispose();

    air2MoulationFocusNode?.dispose();
    air2MoulationTextController?.dispose();

    air2ExtingFocusNode?.dispose();
    air2ExtingTextController?.dispose();

    ignitionExpandableController.dispose();
    threshholdFocusNode?.dispose();
    threshholdTextController?.dispose();

    coolingTimeFocusNode?.dispose();
    coolingTimeTextController?.dispose();

    flameLossFocusNode?.dispose();
    flameLossTextController?.dispose();

    purgeExpandableController.dispose();
    purgePeriodFocusNode?.dispose();
    purgePeriodTextController?.dispose();

    purgeDurationFocusNode?.dispose();
    purgeDurationTextController?.dispose();

    purgeFan1FocusNode?.dispose();
    purgeFan1TextController?.dispose();

    purgeFan2FocusNode?.dispose();
    purgeFan2TextController?.dispose();

    purgeExhFocusNode?.dispose();
    purgeExhTextController?.dispose();

    cleaningExpandableController.dispose();
    stabMoveFocusNode?.dispose();
    stabMoveTextController?.dispose();

    stabPauseFocusNode?.dispose();
    stabPauseTextController?.dispose();

    maxMoveFocusNode?.dispose();
    maxMoveTextController?.dispose();

    maxPauseFocusNode?.dispose();
    maxPauseTextController?.dispose();

    modMoveFocusNode?.dispose();
    modMoveTextController?.dispose();

    modPauseFocusNode?.dispose();
    modPauseTextController?.dispose();

    minMoveFocusNode?.dispose();
    minMoveTextController?.dispose();

    minPauseFocusNode?.dispose();
    minPauseTextController?.dispose();

    extMoveFocusNode?.dispose();
    extMoveTextController?.dispose();

    extPauseFocusNode?.dispose();
    extPauseTextController?.dispose();

    correctionExpandableController.dispose();
    corFlameSensorFocusNode?.dispose();
    corFlameSensorTextController?.dispose();

    corT1FocusNode?.dispose();
    corT1TextController?.dispose();

    corT2FocusNode?.dispose();
    corT2TextController?.dispose();

    corT3FocusNode?.dispose();
    corT3TextController?.dispose();

    corStokerFocusNode?.dispose();
    corStokerTextController?.dispose();
  }
}
