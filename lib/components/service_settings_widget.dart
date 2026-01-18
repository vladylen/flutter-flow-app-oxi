import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'service_settings_model.dart';
export 'service_settings_model.dart';

class ServiceSettingsWidget extends StatefulWidget {
  const ServiceSettingsWidget({
    super.key,
    required this.deviceId,
    required this.token,
    required this.isLoading,
  });

  final String? deviceId;
  final String? token;
  final bool? isLoading;

  @override
  State<ServiceSettingsWidget> createState() => _ServiceSettingsWidgetState();
}

class _ServiceSettingsWidgetState extends State<ServiceSettingsWidget> {
  late ServiceSettingsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServiceSettingsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.configJson = null;
      safeSetState(() {});
      _model.configJson = FFAppState().masterConfigJson;
      safeSetState(() {});
      safeSetState(() {
        _model.dhwIncrTextController?.text = getJsonField(
          FFAppState().masterConfigJson,
          r'''$.equipment.inputs_outputs.output_2.dhw.boiler_temperature_increase''',
        ).toString();

        _model.dhwDisinfTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.equipment.inputs_outputs.output_2.dhw.disinfection_temperature''',
        ).toString();

        _model.pump2TempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.equipment.inputs_outputs.output_2.recirculation_pump.activation_temperature''',
        ).toString();

        _model.dhwHeatTimeTextController?.text = getJsonField(
          _model.configJson,
          r'''$.equipment.inputs_outputs.output_2.dhw.dhw_heating_time''',
        ).toString();

        _model.pump2AntiTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.equipment.inputs_outputs.output_2.recirculation_pump.temperature''',
        ).toString();

        _model.minTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.minimum_boiler_temperature''',
        ).toString();

        _model.maxTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.maximum_boiler_temperature''',
        ).toString();

        _model.stokerTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.stoker_emergency_temperature''',
        ).toString();

        _model.hystLowTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.lower_hysteresis''',
        ).toString();

        _model.hystUpTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.upper_hysteresis''',
        ).toString();

        _model.emergTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.boiler_emergency_temperature''',
        ).toString();

        _model.hystModTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.modulation_hysteresis''',
        ).toString();

        _model.pumpTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.boiler_pump_activation_temperature''',
        ).toString();

        _model.freezeTempTextController?.text = getJsonField(
          _model.configJson,
          r'''$.operating_modes.anti_freeze_temperature''',
        ).toString();

        _model.calorificValueTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.calorific_value''',
        ).toString();

        _model.maxPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.maximum_power''',
        ).toString();

        _model.minPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.minimum_power''',
        ).toString();

        _model.firstDoseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel['1st_fuel_dose']''',
        ).toString();

        _model.augerRateTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.auger_feed_rate''',
        ).toString();

        _model.cycleTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.cycle''',
        ).toString();

        _model.ignFixTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.ignition.fix_value''',
        ).toString();

        _model.ignMinTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.ignition.minimum_fan_power''',
        ).toString();

        _model.ignPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.fuel.ignition_power''',
        ).toString();

        _model.ignMaxTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.ignition.maximum_fan_power''',
        ).toString();

        _model.ignPeriodTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.ignition.modulation_period''',
        ).toString();

        _model.air1MaxPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.max_power''',
        ).toString();

        _model.air1MinPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.min_power''',
        ).toString();

        _model.air1MoulationTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.modulation''',
        ).toString();

        _model.air1ExtingTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_1.extinguishing''',
        ).toString();

        _model.air2IgnTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_2.ignition''',
        ).toString();

        _model.air2MaxPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_2.max_power''',
        ).toString();

        _model.air2MinPowerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_2.min_power''',
        ).toString();

        _model.air2MoulationTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_2.modulation''',
        ).toString();

        _model.air2ExtingTextController?.text = getJsonField(
          _model.configJson,
          r'''$.air_2.extinguishing''',
        ).toString();

        _model.threshholdTextController?.text = getJsonField(
          _model.configJson,
          r'''$.ignition.ignition_threshold''',
        ).toString();

        _model.coolingTimeTextController?.text = getJsonField(
          _model.configJson,
          r'''$.ignition.cooling_time''',
        ).toString();

        _model.flameLossTextController?.text = getJsonField(
          _model.configJson,
          r'''$.ignition.flame_loss''',
        ).toString();

        _model.purgePeriodTextController?.text = getJsonField(
          _model.configJson,
          r'''$.purge.period''',
        ).toString();

        _model.purgeDurationTextController?.text = getJsonField(
          _model.configJson,
          r'''$.purge.duration''',
        ).toString();

        _model.purgeFan1TextController?.text = getJsonField(
          _model.configJson,
          r'''$.purge.fan_power_1''',
        ).toString();

        _model.purgeExhTextController?.text = getJsonField(
          _model.configJson,
          r'''$.purge.exhaust_fan_frequency''',
        ).toString();

        _model.stabMoveTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.stabilization.forward_movement''',
        ).toString();

        _model.stabPauseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.stabilization.pause''',
        ).toString();

        _model.purgeFan2TextController?.text = getJsonField(
          _model.configJson,
          r'''$.purge.fan_power_2''',
        ).toString();

        _model.maxPauseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.maximum_power.pause''',
        ).toString();

        _model.modMoveTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.modulation.forward_movement''',
        ).toString();

        _model.modPauseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.modulation.pause''',
        ).toString();

        _model.minMoveTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.minimum_power.forward_movement''',
        ).toString();

        _model.minPauseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.minimum_power.pause''',
        ).toString();

        _model.maxMoveTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.maximum_power.forward_movement''',
        ).toString();

        _model.extMoveTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.extinguishing.forward_movement''',
        ).toString();

        _model.extPauseTextController?.text = getJsonField(
          _model.configJson,
          r'''$.cleaning.extinguishing.pause''',
        ).toString();

        _model.corFlameSensorTextController?.text = getJsonField(
          _model.configJson,
          r'''$.correction.flame_sensor''',
        ).toString();

        _model.corT1TextController?.text = getJsonField(
          _model.configJson,
          r'''$.correction.boiler_temperature_sensor_t1''',
        ).toString();

        _model.corT2TextController?.text = getJsonField(
          _model.configJson,
          r'''$.correction.temperature_sensor_t2''',
        ).toString();

        _model.corT3TextController?.text = getJsonField(
          _model.configJson,
          r'''$.correction.temperature_sensor_t3''',
        ).toString();

        _model.corStokerTextController?.text = getJsonField(
          _model.configJson,
          r'''$.correction.stoker_extention''',
        ).toString();
      });
    });

    _model.equipmentExpandableController =
        ExpandableController(initialExpanded: false);
    _model.dhwIncrTextController ??= TextEditingController(
        text: getJsonField(
      FFAppState().masterConfigJson,
      r'''$.equipment.inputs_outputs.output_2.dhw.boiler_temperature_increase''',
    ).toString());
    _model.dhwIncrFocusNode ??= FocusNode();

    _model.dhwHeatTimeTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.equipment.inputs_outputs.output_2.dhw.dhw_heating_time''',
    ).toString());
    _model.dhwHeatTimeFocusNode ??= FocusNode();

    _model.dhwDisinfTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.equipment.inputs_outputs.output_2.dhw.disinfection_temperature''',
    ).toString());
    _model.dhwDisinfTempFocusNode ??= FocusNode();

    _model.pump2TempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.equipment.inputs_outputs.output_2.recirculation_pump.activation_temperature''',
    ).toString());
    _model.pump2TempFocusNode ??= FocusNode();

    _model.pump2AntiTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.equipment.inputs_outputs.output_2.recirculation_pump.temperature''',
    ).toString());
    _model.pump2AntiTempFocusNode ??= FocusNode();

    _model.operatingmodeExpandableController =
        ExpandableController(initialExpanded: false);
    _model.minTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.minimum_boiler_temperature''',
    ).toString());
    _model.minTempFocusNode ??= FocusNode();

    _model.maxTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.maximum_boiler_temperature''',
    ).toString());
    _model.maxTempFocusNode ??= FocusNode();

    _model.emergTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.boiler_emergency_temperature''',
    ).toString());
    _model.emergTempFocusNode ??= FocusNode();

    _model.stokerTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.stoker_emergency_temperature''',
    ).toString());
    _model.stokerTempFocusNode ??= FocusNode();

    _model.hystLowTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.lower_hysteresis''',
    ).toString());
    _model.hystLowFocusNode ??= FocusNode();

    _model.hystUpTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.upper_hysteresis''',
    ).toString());
    _model.hystUpFocusNode ??= FocusNode();

    _model.hystModTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.modulation_hysteresis''',
    ).toString());
    _model.hystModFocusNode ??= FocusNode();

    _model.pumpTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.boiler_pump_activation_temperature''',
    ).toString());
    _model.pumpTempFocusNode ??= FocusNode();

    _model.freezeTempTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.operating_modes.anti_freeze_temperature''',
    ).toString());
    _model.freezeTempFocusNode ??= FocusNode();

    _model.fuelExpandableController =
        ExpandableController(initialExpanded: false);
    _model.augerRateTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.auger_feed_rate''',
    ).toString());
    _model.augerRateFocusNode ??= FocusNode();

    _model.calorificValueTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.calorific_value''',
    ).toString());
    _model.calorificValueFocusNode ??= FocusNode();

    _model.cycleTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.cycle''',
    ).toString());
    _model.cycleFocusNode ??= FocusNode();

    _model.maxPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.maximum_power''',
    ).toString());
    _model.maxPowerFocusNode ??= FocusNode();

    _model.minPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.minimum_power''',
    ).toString());
    _model.minPowerFocusNode ??= FocusNode();

    _model.firstDoseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel['1st_fuel_dose']''',
    ).toString());
    _model.firstDoseFocusNode ??= FocusNode();

    _model.ignPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.fuel.ignition_power''',
    ).toString());
    _model.ignPowerFocusNode ??= FocusNode();

    _model.air1ExpandableController =
        ExpandableController(initialExpanded: false);
    _model.ignFixTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.ignition.fix_value''',
    ).toString());
    _model.ignFixFocusNode ??= FocusNode();

    _model.ignMinTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.ignition.minimum_fan_power''',
    ).toString());
    _model.ignMinFocusNode ??= FocusNode();

    _model.ignMaxTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.ignition.maximum_fan_power''',
    ).toString());
    _model.ignMaxFocusNode ??= FocusNode();

    _model.ignPeriodTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.ignition.modulation_period''',
    ).toString());
    _model.ignPeriodFocusNode ??= FocusNode();

    _model.air1MaxPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.max_power''',
    ).toString());
    _model.air1MaxPowerFocusNode ??= FocusNode();

    _model.air1MinPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.min_power''',
    ).toString());
    _model.air1MinPowerFocusNode ??= FocusNode();

    _model.air1MoulationTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.modulation''',
    ).toString());
    _model.air1MoulationFocusNode ??= FocusNode();

    _model.air1ExtingTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_1.extinguishing''',
    ).toString());
    _model.air1ExtingFocusNode ??= FocusNode();

    _model.air2ExpandableController =
        ExpandableController(initialExpanded: false);
    _model.air2IgnTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_2.ignition''',
    ).toString());
    _model.air2IgnFocusNode ??= FocusNode();

    _model.air2MaxPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_2.max_power''',
    ).toString());
    _model.air2MaxPowerFocusNode ??= FocusNode();

    _model.air2MinPowerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_2.min_power''',
    ).toString());
    _model.air2MinPowerFocusNode ??= FocusNode();

    _model.air2MoulationTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_2.modulation''',
    ).toString());
    _model.air2MoulationFocusNode ??= FocusNode();

    _model.air2ExtingTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.air_2.extinguishing''',
    ).toString());
    _model.air2ExtingFocusNode ??= FocusNode();

    _model.ignitionExpandableController =
        ExpandableController(initialExpanded: false);
    _model.threshholdTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.ignition.ignition_threshold''',
    ).toString());
    _model.threshholdFocusNode ??= FocusNode();

    _model.coolingTimeTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.ignition.cooling_time''',
    ).toString());
    _model.coolingTimeFocusNode ??= FocusNode();

    _model.flameLossTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.ignition.flame_loss''',
    ).toString());
    _model.flameLossFocusNode ??= FocusNode();

    _model.purgeExpandableController =
        ExpandableController(initialExpanded: false);
    _model.purgePeriodTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.purge.period''',
    ).toString());
    _model.purgePeriodFocusNode ??= FocusNode();

    _model.purgeDurationTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.purge.duration''',
    ).toString());
    _model.purgeDurationFocusNode ??= FocusNode();

    _model.purgeFan1TextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.purge.fan_power_1''',
    ).toString());
    _model.purgeFan1FocusNode ??= FocusNode();

    _model.purgeFan2TextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.purge.fan_power_2''',
    ).toString());
    _model.purgeFan2FocusNode ??= FocusNode();

    _model.purgeExhTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.purge.exhaust_fan_frequency''',
    ).toString());
    _model.purgeExhFocusNode ??= FocusNode();

    _model.cleaningExpandableController =
        ExpandableController(initialExpanded: false);
    _model.stabMoveTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.stabilization.forward_movement''',
    ).toString());
    _model.stabMoveFocusNode ??= FocusNode();

    _model.stabPauseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.stabilization.pause''',
    ).toString());
    _model.stabPauseFocusNode ??= FocusNode();

    _model.maxMoveTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.maximum_power.forward_movement''',
    ).toString());
    _model.maxMoveFocusNode ??= FocusNode();

    _model.maxPauseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.maximum_power.pause''',
    ).toString());
    _model.maxPauseFocusNode ??= FocusNode();

    _model.modMoveTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.modulation.forward_movement''',
    ).toString());
    _model.modMoveFocusNode ??= FocusNode();

    _model.modPauseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.modulation.pause''',
    ).toString());
    _model.modPauseFocusNode ??= FocusNode();

    _model.minMoveTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.minimum_power.forward_movement''',
    ).toString());
    _model.minMoveFocusNode ??= FocusNode();

    _model.minPauseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.minimum_power.pause''',
    ).toString());
    _model.minPauseFocusNode ??= FocusNode();

    _model.extMoveTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.extinguishing.forward_movement''',
    ).toString());
    _model.extMoveFocusNode ??= FocusNode();

    _model.extPauseTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.cleaning.extinguishing.pause''',
    ).toString());
    _model.extPauseFocusNode ??= FocusNode();

    _model.correctionExpandableController =
        ExpandableController(initialExpanded: false);
    _model.corFlameSensorTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.correction.flame_sensor''',
    ).toString());
    _model.corFlameSensorFocusNode ??= FocusNode();

    _model.corT1TextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.correction.boiler_temperature_sensor_t1''',
    ).toString());
    _model.corT1FocusNode ??= FocusNode();

    _model.corT2TextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.correction.temperature_sensor_t2''',
    ).toString());
    _model.corT2FocusNode ??= FocusNode();

    _model.corT3TextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.correction.temperature_sensor_t3''',
    ).toString());
    _model.corT3FocusNode ??= FocusNode();

    _model.corStokerTextController ??= TextEditingController(
        text: getJsonField(
      _model.configJson,
      r'''$.correction.stoker_extention''',
    ).toString());
    _model.corStokerFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: MediaQuery.sizeOf(context).height * 1.189,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: Image.asset(
            'assets/images/120.jpg',
          ).image,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListView(
              padding: EdgeInsets.zero,
              primary: false,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 10.0),
                  child: Container(
                    width: double.infinity,
                    color: Color(0x00000000),
                    child: ExpandableNotifier(
                      controller: _model.equipmentExpandableController,
                      child: ExpandablePanel(
                        header: Text(
                          FFLocalizations.of(context).getText(
                            'mytsf3ux' /* EQUIPMENT */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'GothamPRO Narrow',
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        collapsed: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              FFLocalizations.of(context).getText(
                                'zjzkvgpy' /* Configuration of peripherals a... */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'GothamPRO Narrow',
                                    color: Color(0x8A000000),
                                    letterSpacing: 0.0,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        expanded: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'aqo24z02' /* HEAT CARRIER */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.heatCarrierValueController ??=
                                            FormFieldController<String>(
                                      _model.heatCarrierValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.heat_carrier''',
                                      ).toString(),
                                    ),
                                    options:
                                        List<String>.from(['water', 'air']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'r64o93ho' /* Water */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'snc4787w' /* Air */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.heatCarrierValue = val);
                                      _model.updatedJson100 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.heat_carrier',
                                        _model.heatCarrierValue,
                                      );
                                      _model.configJson = _model.updatedJson100;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'linh7s0h' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        15.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'peorwwwh' /* Sensor T1 Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller: _model.t1TypeValueController ??=
                                        FormFieldController<String>(
                                      _model.t1TypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.sensor_t1.type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['1kom_ptc', '2kom_ptc', '5kom_ntc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '7fnvbaby' /* 1 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'uz8h4if8' /* 2 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '47vycnsc' /* 5 kΩ NTC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.t1TypeValue = val);
                                      _model.updatedJson101 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.sensor_t1.type',
                                        _model.t1TypeValue,
                                      );
                                      _model.configJson = _model.updatedJson101;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'h11dg3gt' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'lf8u1kvg' /* Sensor T2 Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller: _model.t2TypeValueController ??=
                                        FormFieldController<String>(
                                      _model.t2TypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.sensor_t2.type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['1kom_ptc', '2kom_ptc', '5kom_ntc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'k154gtlp' /* 1 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '0pef61wh' /* 2 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'v3gbebrn' /* 5 kΩ NTC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.t2TypeValue = val);
                                      _model.updatedJson102 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.sensor_t2.type',
                                        _model.t2TypeValue,
                                      );
                                      _model.configJson = _model.updatedJson102;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '4bb55vg2' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'k2rv9h8s' /* Stoker Sensor Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.stokerTypeValueController ??=
                                            FormFieldController<String>(
                                      _model.stokerTypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.stoker_temperature_sensor''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['1kom_ptc', '2kom_ptc', '5kom_ntc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '7kox1mg7' /* 1 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'qgk9kndh' /* 2 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'kdykb2bp' /* 5 kΩ NTC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.stokerTypeValue = val);
                                      _model.updatedJson106 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.stoker_temperature_sensor',
                                        _model.stokerTypeValue,
                                      );
                                      _model.configJson = _model.updatedJson106;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'd40ookr1' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'pnwkv2x8' /* Sensor T3 Function */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color:
                                            _model.heatCarrierValue == 'water'
                                                ? FlutterFlowTheme.of(context)
                                                    .primaryText
                                                : FlutterFlowTheme.of(context)
                                                    .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.t3FunctionValueController ??=
                                            FormFieldController<String>(
                                      _model.t3FunctionValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.sensor_t3''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['off', 'flue_gas_temperature']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'ah6kf4ww' /* OFF */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '75ca1v39' /* Flue Gas Temp. */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.t3FunctionValue = val);
                                      _model.updatedJson103 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.sensor_t3',
                                        _model.t3FunctionValue,
                                      );
                                      _model.configJson = _model.updatedJson103;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'gk5jzltg' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    disabled:
                                        _model.heatCarrierValue != 'water',
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'fbqua5pg' /* Photo Sensor Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.photoSensValueController ??=
                                            FormFieldController<String>(
                                      _model.photoSensValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.photo_sensor_type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['nsl_4960', 'tept5700']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '9mizkr85' /* NSL-4960 */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '6zqyt6bl' /* TEPT5700 */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.photoSensValue = val);
                                      _model.updatedJson104 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.photo_sensor_type',
                                        _model.photoSensValue,
                                      );
                                      _model.configJson = _model.updatedJson104;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'vtst3sri' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'b3t5j5td' /* Sensor T5 Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller: _model.t5TypeValueController ??=
                                        FormFieldController<String>(
                                      _model.t5TypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.sensors.sensor_t5.type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['1kom_ptc', '2kom_ptc', '5kom_ntc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '9psl5109' /* 1 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '9ibarwqw' /* 2 kΩ PTC */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'v50a1kfi' /* 5 kΩ NTC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.t5TypeValue = val);
                                      _model.updatedJson105 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.sensors.sensor_t5.type',
                                        _model.t5TypeValue,
                                      );
                                      _model.configJson = _model.updatedJson105;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'o2t8wjns' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'jazfjqj2' /* Output2 Function */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.out2FunctionValueController ??=
                                            FormFieldController<String>(
                                      _model.out2FunctionValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.output_2.status''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from([
                                      'dhw',
                                      'exhaust_fan',
                                      'recirculation_pump',
                                      'off'
                                    ]),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '13rj96gc' /* DHW */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'n25o470f' /* Exhaust Fan */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '906qpzgu' /* Heating Pump2 */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        't4zy4tai' /* OFF */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.out2FunctionValue = val);
                                      _model.updatedJson107 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.output_2.status',
                                        _model.out2FunctionValue,
                                      );
                                      _model.configJson = _model.updatedJson107;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'kugs0go1' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'fcm4dqfa' /* (DHW) Boiler Temperature Incre... */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue == 'dhw'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.dhwIncrTextController,
                                        focusNode: _model.dhwIncrFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.dhwIncrTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson108 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'equipment.inputs_outputs.output_2.dhw.boiler_temperature_increase',
                                              _model.dhwIncrTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson108;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        readOnly:
                                            _model.out2FunctionValue != 'dhw',
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .dhwIncrTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '6yx80i41' /* (DHW) Heating Time */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue == 'dhw'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.dhwHeatTimeTextController,
                                        focusNode: _model.dhwHeatTimeFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.dhwHeatTimeTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson109 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'equipment.inputs_outputs.output_2.dhw.dhw_heating_time',
                                              _model.dhwHeatTimeTextController
                                                  .text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson109;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        readOnly:
                                            _model.out2FunctionValue != 'dhw',
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .dhwHeatTimeTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '99q7eilr' /* (DHW) Disinfection Temperature */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue == 'dhw'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.dhwDisinfTempTextController,
                                        focusNode:
                                            _model.dhwDisinfTempFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.dhwDisinfTempTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson110 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'equipment.inputs_outputs.output_2.dhw.disinfection_temperature',
                                              _model.dhwDisinfTempTextController
                                                  .text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson110;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        readOnly:
                                            _model.out2FunctionValue != 'dhw',
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .dhwDisinfTempTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'new4c17w' /* Pump2 Activation Temperature */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue ==
                                                'recirculation_pump'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.pump2TempTextController,
                                        focusNode: _model.pump2TempFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.pump2TempTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson111 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'equipment.inputs_outputs.output_2.recirculation_pump.activation_temperature',
                                              _model
                                                  .pump2TempTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson111;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        readOnly: _model.out2FunctionValue !=
                                            'recirculation_pump',
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .pump2TempTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'gd4y8lb6' /* Pump2 Anti-Freeze */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue ==
                                                'recirculation_pump'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.pump2antifreezValueController ??=
                                            FormFieldController<String>(
                                      _model.pump2antifreezValue ??=
                                          getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.output_2.recirculation_pump.anti_freeze_status''',
                                      ).toString(),
                                    ),
                                    options:
                                        List<String>.from(['true', 'false']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'ddgaxo1q' /* ON */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'nbqv0gkh' /* OFF */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(() =>
                                          _model.pump2antifreezValue = val);
                                      _model.updatedJson112 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.output_2.recirculation_pump.anti_freeze_status',
                                        _model.pump2antifreezValue,
                                      );
                                      _model.configJson = _model.updatedJson112;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '109esmuz' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    disabled: _model.out2FunctionValue !=
                                        'recirculation_pump',
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'yby3hvap' /* Pump2 Anti-Freeze Temperature */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue ==
                                                'recirculation_pump'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.pump2AntiTempTextController,
                                        focusNode:
                                            _model.pump2AntiTempFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.pump2AntiTempTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson113 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'equipment.inputs_outputs.output_2.recirculation_pump.temperature',
                                              _model.pump2AntiTempTextController
                                                  .text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson113;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        readOnly: _model.out2FunctionValue !=
                                            'recirculation_pump',
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .pump2AntiTempTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'uzzdwfo3' /* Exhaust Fan Invertion */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: _model.out2FunctionValue ==
                                                'exhaust_fan'
                                            ? FlutterFlowTheme.of(context)
                                                .primaryText
                                            : FlutterFlowTheme.of(context)
                                                .error,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.out2InversionValueController ??=
                                            FormFieldController<String>(
                                      _model.out2InversionValue ??=
                                          getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.output_2.exhaust_fan.inversion''',
                                      ).toString(),
                                    ),
                                    options:
                                        List<String>.from(['true', 'false']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'orgad3cs' /* ON */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '2c3lihh4' /* OFF */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(() =>
                                          _model.out2InversionValue = val);
                                      _model.updatedJson114 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.output_2.exhaust_fan.inversion',
                                        _model.out2InversionValue,
                                      );
                                      _model.configJson = _model.updatedJson114;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'b49g8u46' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    disabled: _model.out2FunctionValue !=
                                        'exhaust_fan',
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '2t0xkv6t' /* Output6 Function */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.out6FunctionValueController ??=
                                            FormFieldController<String>(
                                      _model.out6FunctionValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.output_6''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(
                                        ['fan_2', 'exhaust_fan', 'feeder']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'rawz3c2s' /* FAN 2 */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '06yd63ho' /* Exhaust Fan */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '34gifzd1' /* Ash Auger */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.out6FunctionValue = val);
                                      _model.updatedJson119 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.output_6',
                                        _model.out6FunctionValue,
                                      );
                                      _model.configJson = _model.updatedJson119;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '1opqdl18' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 1.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'jmkledfd' /* RT Function */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.rtFunctionValueController ??=
                                            FormFieldController<String>(
                                      _model.rtFunctionValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.rt''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from([
                                      'room_thermostat',
                                      'room_thermostat_boil_pump',
                                      'room_thermostat_pump',
                                      'output_emergency',
                                      'boiler_thermostat'
                                    ]),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'uopwj9hy' /* RT (Boiler) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'yzwl7xn4' /* RT (Boiler + Pump) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'ag7gq3kc' /* RT (Pump) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'x0fhu572' /* Alarm output */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '2o9hynt0' /* Boiler Thermostat */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.rtFunctionValue = val);
                                      _model.updatedJson115 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.rt',
                                        _model.rtFunctionValue,
                                      );
                                      _model.configJson = _model.updatedJson115;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '8o7cshb9' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'r49i167o' /* Room Thermostat Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller: _model.rtTypeValueController ??=
                                        FormFieldController<String>(
                                      _model.rtTypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.rt.type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(['no', 'nc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'q26xw3sr' /* NO */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '36zl2hxs' /* NC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.rtTypeValue = val);
                                      _model.updatedJson116 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.rt.type',
                                        _model.rtTypeValue,
                                      );
                                      _model.configJson = _model.updatedJson116;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'hbw3yi1n' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'z3ogju68' /* STB Function */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.stbFunctionValueController ??=
                                            FormFieldController<String>(
                                      _model.stbFunctionValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.stb''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from([
                                      'boiler_thermostat',
                                      'room_thermostat',
                                      'room_thermostat_boil_pump',
                                      'room_thermostat_pump',
                                      'thermostat_pump2'
                                    ]),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '0jouso8b' /* Boiler Thermostat */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'vvx01ugt' /* RT (Boiler) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '64mhin3g' /* RT (Boiler + Pump) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'w3qqadbx' /* RT (Pump) */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'g0fgfg1n' /* Pump2 Thermostat */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.stbFunctionValue = val);
                                      _model.updatedJson117 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.stb',
                                        _model.stbFunctionValue,
                                      );
                                      _model.configJson = _model.updatedJson117;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'agcey710' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        2.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '2damcz7l' /* STB Type */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.stbTypeValueController ??=
                                            FormFieldController<String>(
                                      _model.stbTypeValue ??= getJsonField(
                                        FFAppState().masterConfigJson,
                                        r'''$.equipment.inputs_outputs.stb.type''',
                                      ).toString(),
                                    ),
                                    options: List<String>.from(['no', 'nc']),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'mfaj2lih' /* NO */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '6o2co8x8' /* NC */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.stbTypeValue = val);
                                      _model.updatedJson118 =
                                          await actions.updateJsonPath(
                                        _model.configJson!,
                                        'equipment.inputs_outputs.stb.type',
                                        _model.stbTypeValue,
                                      );
                                      _model.configJson = _model.updatedJson118;
                                      safeSetState(() {});

                                      safeSetState(() {});
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.2,
                                    height: 30.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          letterSpacing: 0.0,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '2bkke4ku' /* Select.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 15.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderWidth: 1.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 0.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        theme: ExpandableThemeData(
                          tapHeaderToExpand: true,
                          tapBodyToExpand: false,
                          tapBodyToCollapse: false,
                          headerAlignment:
                              ExpandablePanelHeaderAlignment.center,
                          hasIcon: true,
                          expandIcon: FontAwesomeIcons.tools,
                          collapseIcon: FontAwesomeIcons.tools,
                          iconColor: FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.operatingmodeExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'wsj8w3m9' /* OPERATING MODE */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'dw8kyv39' /* Power limits and PID strategy */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'mc79unut' /* Minimum Boiler Temperature */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.minTempTextController,
                                          focusNode: _model.minTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.minTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson8 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.minimum_boiler_temperature',
                                                _model
                                                    .minTempTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson8;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .minTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'wqa4eoyt' /* Maximum Boiler Temperature */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.maxTempTextController,
                                          focusNode: _model.maxTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.maxTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson9 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.maximum_boiler_temperature',
                                                _model
                                                    .maxTempTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson9;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .maxTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '56vxt4ui' /* Boiler Emergency Temperature */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.emergTempTextController,
                                          focusNode: _model.emergTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.emergTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson10 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.boiler_emergency_temperature',
                                                _model.emergTempTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson10;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .emergTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '2npoetv0' /* Stoker Emergency Temperature */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.stokerTempTextController,
                                          focusNode: _model.stokerTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.stokerTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson11 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.stoker_emergency_temperature',
                                                _model.stokerTempTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson11;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .stokerTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'my9pyk57' /* Lower Hysteresis */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.hystLowTextController,
                                          focusNode: _model.hystLowFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.hystLowTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson12 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.lower_hysteresis',
                                                _model
                                                    .hystLowTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson12;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .hystLowTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'nb8plpfo' /* Upper Hysteresis */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.hystUpTextController,
                                          focusNode: _model.hystUpFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.hystUpTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson13 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.upper_hysteresis',
                                                _model
                                                    .hystUpTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson13;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .hystUpTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ws7evpyi' /* Modulation Hysteresis */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.hystModTextController,
                                          focusNode: _model.hystModFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.hystModTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson14 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.modulation_hysteresis',
                                                _model
                                                    .hystModTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson14;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .hystModTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ahjpxmrp' /* Boiler Pump Activation Tempera... */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.pumpTempTextController,
                                          focusNode: _model.pumpTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.pumpTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson15 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.boiler_pump_activation_temperature',
                                                _model.pumpTempTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson15;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .pumpTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      's6n2pfy8' /* Boiler Pump Operating Mode */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: FlutterFlowDropDown<String>(
                                      controller:
                                          _model.pumpModeValueController ??=
                                              FormFieldController<String>(
                                        _model.pumpModeValue ??= getJsonField(
                                          FFAppState().masterConfigJson,
                                          r'''$.operating_modes.boiler_pump_operating_mode''',
                                        ).toString(),
                                      ),
                                      options: List<String>.from(
                                          ['mode_1', 'mode_2']),
                                      optionLabels: [
                                        FFLocalizations.of(context).getText(
                                          '7wdwupad' /* Mode 1 */,
                                        ),
                                        FFLocalizations.of(context).getText(
                                          '9rh1j35o' /* Mode 2 */,
                                        )
                                      ],
                                      onChanged: (val) async {
                                        safeSetState(
                                            () => _model.pumpModeValue = val);
                                        _model.updatedJson16 =
                                            await actions.updateJsonPath(
                                          _model.configJson!,
                                          'operating_modes.boiler_pump_operating_mode',
                                          _model.pumpModeValue,
                                        );
                                        _model.configJson =
                                            _model.updatedJson16;
                                        safeSetState(() {});

                                        safeSetState(() {});
                                      },
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      height: 30.0,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'GothamPRO Narrow',
                                            letterSpacing: 0.0,
                                          ),
                                      hintText:
                                          FFLocalizations.of(context).getText(
                                        'w589c0yr' /* Select... */,
                                      ),
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 15.0,
                                      ),
                                      fillColor: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      elevation: 2.0,
                                      borderColor: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      borderWidth: 1.0,
                                      borderRadius: 8.0,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          2.0, 0.0, 0.0, 0.0),
                                      hidesUnderline: true,
                                      isOverButton: false,
                                      isSearchable: false,
                                      isMultiSelect: false,
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'cdphz6ta' /* Anti-Freeze */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: FlutterFlowDropDown<String>(
                                      controller:
                                          _model.freezeDropValueController ??=
                                              FormFieldController<String>(
                                        _model.freezeDropValue ??= getJsonField(
                                          FFAppState().masterConfigJson,
                                          r'''$.operating_modes.anti_freeze''',
                                        ).toString(),
                                      ),
                                      options:
                                          List<String>.from(['false', 'true']),
                                      optionLabels: [
                                        FFLocalizations.of(context).getText(
                                          'eg9hvbl9' /* OFF */,
                                        ),
                                        FFLocalizations.of(context).getText(
                                          'xe3gbqqo' /* ON */,
                                        )
                                      ],
                                      onChanged: (val) async {
                                        safeSetState(
                                            () => _model.freezeDropValue = val);
                                        _model.updatedJson17 =
                                            await actions.updateJsonPath(
                                          _model.configJson!,
                                          'operating_modes.anti_freeze',
                                          _model.freezeDropValue,
                                        );
                                        _model.configJson =
                                            _model.updatedJson17;
                                        safeSetState(() {});

                                        safeSetState(() {});
                                      },
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      height: 30.0,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'GothamPRO Narrow',
                                            letterSpacing: 0.0,
                                          ),
                                      hintText:
                                          FFLocalizations.of(context).getText(
                                        'r3xi9r3u' /* Select... */,
                                      ),
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 15.0,
                                      ),
                                      fillColor: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      elevation: 2.0,
                                      borderColor: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      borderWidth: 1.0,
                                      borderRadius: 8.0,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 0.0, 0.0),
                                      hidesUnderline: true,
                                      isOverButton: false,
                                      isSearchable: false,
                                      isMultiSelect: false,
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'fagbq3ka' /* Anti-Freeze Temperature */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.freezeTempTextController,
                                          focusNode: _model.freezeTempFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.freezeTempTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson18 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'operating_modes.anti_freeze_temperature',
                                                _model.freezeTempTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson18;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .freezeTempTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: FontAwesomeIcons.temperatureLow,
                            collapseIcon: FontAwesomeIcons.temperatureLow,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 16.0, 10.0),
                  child: Container(
                    width: double.infinity,
                    color: Color(0x00000000),
                    child: ExpandableNotifier(
                      controller: _model.fuelExpandableController,
                      child: ExpandablePanel(
                        header: Text(
                          FFLocalizations.of(context).getText(
                            'e9tyc1t7' /* FUEL */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    fontFamily: 'GothamPRO Narrow',
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        collapsed: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              FFLocalizations.of(context).getText(
                                'ndaknau5' /* Supply intervals and dosage */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'GothamPRO Narrow',
                                    color: Color(0x8A000000),
                                    letterSpacing: 0.0,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        expanded: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'urqjf6a8' /* Feeder Feed Rate, g/h */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.augerRateTextController,
                                        focusNode: _model.augerRateFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.augerRateTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson1 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.auger_feed_rate',
                                              _model
                                                  .augerRateTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson1;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .augerRateTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '88v3jeha' /* Calorific Value */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.calorificValueTextController,
                                        focusNode:
                                            _model.calorificValueFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.calorificValueTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson2 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.calorific_value',
                                              _model
                                                  .calorificValueTextController
                                                  .text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson2;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .calorificValueTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'vuehoobx' /* Cycle, sec */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller: _model.cycleTextController,
                                        focusNode: _model.cycleFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.cycleTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson3 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.cycle',
                                              _model.cycleTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson3;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .cycleTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '1r5tyr28' /* Maximum Power, kW */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.maxPowerTextController,
                                        focusNode: _model.maxPowerFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.maxPowerTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson4 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.maximum_power',
                                              _model
                                                  .maxPowerTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson4;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .maxPowerTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '14qgxvj2' /* Minimum Power, kW */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.minPowerTextController,
                                        focusNode: _model.minPowerFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.minPowerTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson5 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.minimum_power',
                                              _model
                                                  .minPowerTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson5;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .minPowerTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'v6mb700a' /* 1st Fuel Dose, sec */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.firstDoseTextController,
                                        focusNode: _model.firstDoseFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.firstDoseTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson6 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.1st_fuel_dose',
                                              _model
                                                  .firstDoseTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson6;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .firstDoseTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '853bk64x' /* Ignition Power, % */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'GothamPRO Narrow',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      child: TextFormField(
                                        controller:
                                            _model.ignPowerTextController,
                                        focusNode: _model.ignPowerFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.ignPowerTextController',
                                          Duration(milliseconds: 2000),
                                          () async {
                                            _model.updatedJson7 =
                                                await actions.updateJsonPath(
                                              _model.configJson!,
                                              'fuel.ignition_power',
                                              _model
                                                  .ignPowerTextController.text,
                                            );
                                            _model.configJson =
                                                _model.updatedJson7;
                                            safeSetState(() {});

                                            safeSetState(() {});
                                          },
                                        ),
                                        autofocus: false,
                                        enabled: true,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          isDense: true,
                                          labelStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          hintStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .override(
                                                    fontFamily:
                                                        'GothamPRO Narrow',
                                                    letterSpacing: 0.0,
                                                  ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        cursorColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryText,
                                        enableInteractiveSelection: true,
                                        validator: _model
                                            .ignPowerTextControllerValidator
                                            .asValidator(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        theme: ExpandableThemeData(
                          tapHeaderToExpand: true,
                          tapBodyToExpand: false,
                          tapBodyToCollapse: false,
                          headerAlignment:
                              ExpandablePanelHeaderAlignment.center,
                          hasIcon: true,
                          expandIcon: FontAwesomeIcons.fireAlt,
                          collapseIcon: FontAwesomeIcons.fireAlt,
                          iconColor: FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.air1ExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'lgitgitj' /* AIR 1 */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'k03b70tv' /* Main blower speed and limits */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'wbzctokh' /* Modulated ignition */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: FlutterFlowDropDown<String>(
                                      controller:
                                          _model.ignModeValueController ??=
                                              FormFieldController<String>(
                                        _model.ignModeValue ??= getJsonField(
                                          FFAppState().masterConfigJson,
                                          r'''$.air_1.ignition.modulation''',
                                        ).toString(),
                                      ),
                                      options:
                                          List<String>.from(['false', 'true']),
                                      optionLabels: [
                                        FFLocalizations.of(context).getText(
                                          'njuezrem' /* OFF */,
                                        ),
                                        FFLocalizations.of(context).getText(
                                          'd5rwv1qc' /* ON */,
                                        )
                                      ],
                                      onChanged: (val) async {
                                        safeSetState(
                                            () => _model.ignModeValue = val);
                                        _model.updatedJson20 =
                                            await actions.updateJsonPath(
                                          _model.configJson!,
                                          'air_1.ignition.modulation',
                                          _model.ignModeValue,
                                        );
                                        _model.configJson =
                                            _model.updatedJson20;
                                        safeSetState(() {});

                                        safeSetState(() {});
                                      },
                                      width: MediaQuery.sizeOf(context).width *
                                          0.2,
                                      height: 30.0,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'GothamPRO Narrow',
                                            letterSpacing: 0.0,
                                          ),
                                      hintText:
                                          FFLocalizations.of(context).getText(
                                        'agt34vwq' /* Select... */,
                                      ),
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 15.0,
                                      ),
                                      fillColor: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      elevation: 2.0,
                                      borderColor: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      borderWidth: 1.0,
                                      borderRadius: 8.0,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 1.0, 0.0),
                                      hidesUnderline: true,
                                      isOverButton: false,
                                      isSearchable: false,
                                      isMultiSelect: false,
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'gbmhbihy' /* Ignition Fix Value, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: _model.ignModeValue == 'false'
                                              ? FlutterFlowTheme.of(context)
                                                  .error
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.ignFixTextController,
                                          focusNode: _model.ignFixFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.ignFixTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson21 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.ignition.fix_value',
                                                _model
                                                    .ignFixTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson21;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          readOnly:
                                              _model.ignModeValue == 'false',
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .ignFixTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '1qn5drho' /* Igniition Min Value, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: _model.ignModeValue == 'false'
                                              ? FlutterFlowTheme.of(context)
                                                  .error
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.ignMinTextController,
                                          focusNode: _model.ignMinFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.ignMinTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson22 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.ignition.minimum_fan_power',
                                                _model
                                                    .ignMinTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson22;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          readOnly:
                                              _model.ignModeValue == 'false',
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .ignMinTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '4ybyedk5' /* Ignition Max Value, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: _model.ignModeValue == 'false'
                                              ? FlutterFlowTheme.of(context)
                                                  .error
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.ignMaxTextController,
                                          focusNode: _model.ignMaxFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.ignMaxTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson23 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.ignition.maximum_fan_power',
                                                _model
                                                    .ignMaxTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson23;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          readOnly:
                                              _model.ignModeValue == 'false',
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .ignMaxTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'cifkbd43' /* Ignition Modulation Period, se... */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: _model.ignModeValue == 'false'
                                              ? FlutterFlowTheme.of(context)
                                                  .error
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.ignPeriodTextController,
                                          focusNode: _model.ignPeriodFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.ignPeriodTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson24 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.ignition.modulation_period',
                                                _model.ignPeriodTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson24;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          readOnly:
                                              _model.ignModeValue == 'false',
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .ignPeriodTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ktw2akaq' /* Maximum Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air1MaxPowerTextController,
                                          focusNode:
                                              _model.air1MaxPowerFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air1MaxPowerTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson25 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.max_power',
                                                _model
                                                    .air1MaxPowerTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson25;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air1MaxPowerTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ubfar7oi' /* Minimum Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air1MinPowerTextController,
                                          focusNode:
                                              _model.air1MinPowerFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air1MinPowerTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson26 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.min_power',
                                                _model
                                                    .air1MinPowerTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson26;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air1MinPowerTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'r9nd9itf' /* Modulation Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller: _model
                                              .air1MoulationTextController,
                                          focusNode:
                                              _model.air1MoulationFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air1MoulationTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson27 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.modulation',
                                                _model
                                                    .air1MoulationTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson27;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air1MoulationTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ingcpzq0' /* Extinguishing Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air1ExtingTextController,
                                          focusNode: _model.air1ExtingFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air1ExtingTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson28 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_1.extinguishing',
                                                _model.air1ExtingTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson28;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air1ExtingTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: Icons.air,
                            collapseIcon: Icons.air,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.air2ExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'btit0csj' /* AIR 2 */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'afirrhjv' /* Secondary fan or exhaust setti... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'gck8jgoq' /* Ignition Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air2IgnTextController,
                                          focusNode: _model.air2IgnFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air2IgnTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson31 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_2.ignition',
                                                _model
                                                    .air2IgnTextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson31;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air2IgnTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'c36dg3mk' /* Maximum Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air2MaxPowerTextController,
                                          focusNode:
                                              _model.air2MaxPowerFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air2MaxPowerTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson32 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_2.max_power',
                                                _model
                                                    .air2MaxPowerTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson32;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air2MaxPowerTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'capknfa3' /* Minimum Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air2MinPowerTextController,
                                          focusNode:
                                              _model.air2MinPowerFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air2MinPowerTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson33 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_2.min_power',
                                                _model
                                                    .air2MinPowerTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson33;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air2MinPowerTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '7ykiygog' /* Modulation Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller: _model
                                              .air2MoulationTextController,
                                          focusNode:
                                              _model.air2MoulationFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air2MoulationTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson34 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_2.modulation',
                                                _model
                                                    .air2MoulationTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson34;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air2MoulationTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'mo4m6png' /* Extinguishing Fan Power, % */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.air2ExtingTextController,
                                          focusNode: _model.air2ExtingFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.air2ExtingTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson35 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'air_2.extinguishing',
                                                _model.air2ExtingTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson35;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .air2ExtingTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: Icons.air,
                            collapseIcon: Icons.air,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.ignitionExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'e7z6u8mu' /* IGNITION */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'g8tedrfs' /* Igniter duration and flame det... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'm4zk3iaq' /* Ignition Threshold */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.threshholdTextController,
                                          focusNode: _model.threshholdFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.threshholdTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson41 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'ignition.ignition_threshold',
                                                _model.threshholdTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson41;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .threshholdTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '9mdn2v3o' /* Cooling Time */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.coolingTimeTextController,
                                          focusNode:
                                              _model.coolingTimeFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.coolingTimeTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson42 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'ignition.cooling_time',
                                                _model.coolingTimeTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson42;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .coolingTimeTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'c9tej1sh' /* Flame Loss */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.flameLossTextController,
                                          focusNode: _model.flameLossFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.flameLossTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson43 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'ignition.flame_loss',
                                                _model.flameLossTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson43;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .flameLossTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: Icons.flare,
                            collapseIcon: Icons.flare,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.purgeExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'clz35t41' /* PURGE */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'phberelv' /* Fan blow-out duration and inte... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'z5tr8uix' /* Purge Period */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.purgePeriodTextController,
                                          focusNode:
                                              _model.purgePeriodFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.purgePeriodTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson51 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'purge.period',
                                                _model.purgePeriodTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson51;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .purgePeriodTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'aoyvuiv3' /* Purge Duration */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller: _model
                                              .purgeDurationTextController,
                                          focusNode:
                                              _model.purgeDurationFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.purgeDurationTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson52 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'purge.duration',
                                                _model
                                                    .purgeDurationTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson52;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .purgeDurationTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'o5455n6o' /* Fan Power 1 */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.purgeFan1TextController,
                                          focusNode: _model.purgeFan1FocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.purgeFan1TextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson53 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'purge.fan_power_1',
                                                _model.purgeFan1TextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson53;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .purgeFan1TextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'tmgnlj4z' /* Fan Power 2 */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.purgeFan2TextController,
                                          focusNode: _model.purgeFan2FocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.purgeFan2TextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson54 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'purge.fan_power_2',
                                                _model.purgeFan2TextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson54;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .purgeFan2TextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      't1zzwm8d' /* Exhaust Fan Frequency */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.purgeExhTextController,
                                          focusNode: _model.purgeExhFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.purgeExhTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson55 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'purge.exhaust_fan_frequency',
                                                _model.purgeExhTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson55;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .purgeExhTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: FontAwesomeIcons.fan,
                            collapseIcon: FontAwesomeIcons.fan,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.cleaningExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'oyizypto' /* CLEANING */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'e0j0sypy' /* Mechanism intervals and moving... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '42rihl6v' /* Cleaning System Invertion */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: FlutterFlowDropDown<String>(
                                        controller: _model
                                                .cleanInvertionValueController ??=
                                            FormFieldController<String>(
                                          _model.cleanInvertionValue ??=
                                              getJsonField(
                                            FFAppState().masterConfigJson,
                                            r'''$.cleaning.inversion''',
                                          ).toString(),
                                        ),
                                        options: List<String>.from(
                                            ['false', 'true']),
                                        optionLabels: [
                                          FFLocalizations.of(context).getText(
                                            '1eqni7q2' /* OFF */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            'nz0qg3gh' /* ON */,
                                          )
                                        ],
                                        onChanged: (val) async {
                                          safeSetState(() =>
                                              _model.cleanInvertionValue = val);
                                          _model.updatedJson70 =
                                              await actions.updateJsonPath(
                                            _model.configJson!,
                                            'cleaning.inversion',
                                            _model.cleanInvertionValue,
                                          );
                                          _model.configJson =
                                              _model.updatedJson70;
                                          safeSetState(() {});
                                          FFAppState().masterConfigJson =
                                              _model.configJson!;
                                          safeSetState(() {});

                                          safeSetState(() {});
                                        },
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        height: 30.0,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'GothamPRO Narrow',
                                              letterSpacing: 0.0,
                                            ),
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          'uh1kxayr' /* Select... */,
                                        ),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 15.0,
                                        ),
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        elevation: 2.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                        borderWidth: 1.0,
                                        borderRadius: 8.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            2.0, 0.0, 1.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: false,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'wt7kkc7w' /* STABILIZATION */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.15,
                                          child: TextFormField(
                                            controller:
                                                _model.stabMoveTextController,
                                            focusNode: _model.stabMoveFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.stabMoveTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson71 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'cleaning.stabilization.forward_movement',
                                                  _model.stabMoveTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson71;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'tvkqfani' /* Movement */,
                                              ),
                                              alignLabelWithHint: false,
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .stabMoveTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        child: TextFormField(
                                          controller:
                                              _model.stabPauseTextController,
                                          focusNode: _model.stabPauseFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.stabPauseTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson72 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'cleaning.stabilization.pause',
                                                _model.stabPauseTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson72;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'e3diijwq' /* Pause */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .stabPauseTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'aytssbqr' /* MAXIMUM POWER */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.15,
                                          child: TextFormField(
                                            controller:
                                                _model.maxMoveTextController,
                                            focusNode: _model.maxMoveFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.maxMoveTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson73 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'cleaning.maximum_power.forward_movement',
                                                  _model.maxMoveTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson73;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '560h42vz' /* Movement */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .maxMoveTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        child: TextFormField(
                                          controller:
                                              _model.maxPauseTextController,
                                          focusNode: _model.maxPauseFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.maxPauseTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson74 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'cleaning.maximum_power.pause',
                                                _model.maxPauseTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson74;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'rtoxeyf9' /* Pause */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .maxPauseTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'ujm25j99' /* MODULATION */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.15,
                                          child: TextFormField(
                                            controller:
                                                _model.modMoveTextController,
                                            focusNode: _model.modMoveFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.modMoveTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson75 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'cleaning.modulation.forward_movement',
                                                  _model.modMoveTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson75;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '0ttovlf4' /* Movement */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .modMoveTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        child: TextFormField(
                                          controller:
                                              _model.modPauseTextController,
                                          focusNode: _model.modPauseFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.modPauseTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson76 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'cleaning.modulation.pause',
                                                _model.modPauseTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson76;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '838qdpce' /* Pause */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .modPauseTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'bjmn8zpw' /* MINIMUM POWER */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.15,
                                          child: TextFormField(
                                            controller:
                                                _model.minMoveTextController,
                                            focusNode: _model.minMoveFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.minMoveTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson77 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'cleaning.minimum_power.forward_movement',
                                                  _model.minMoveTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson77;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'xx0h5snc' /* Movement */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .minMoveTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        child: TextFormField(
                                          controller:
                                              _model.minPauseTextController,
                                          focusNode: _model.minPauseFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.minPauseTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson78 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'cleaning.minimum_power.pause',
                                                _model.minPauseTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson78;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'dz0g9v2k' /* Pause */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .minPauseTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'm16up454' /* EXTINGUISHING */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.15,
                                          child: TextFormField(
                                            controller:
                                                _model.extMoveTextController,
                                            focusNode: _model.extMoveFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.extMoveTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson79 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'cleaning.extinguishing.forward_movement',
                                                  _model.extMoveTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson79;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'vo4yri0f' /* Movement */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .extMoveTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          5.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.15,
                                        child: TextFormField(
                                          controller:
                                              _model.extPauseTextController,
                                          focusNode: _model.extPauseFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.extPauseTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson80 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'cleaning.extinguishing.pause',
                                                _model.extPauseTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson80;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '8dfvaj0d' /* Pause */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .extPauseTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: Icons.cleaning_services,
                            collapseIcon: Icons.cleaning_services,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      color: Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.correctionExpandableController,
                        child: ExpandablePanel(
                          header: Text(
                            FFLocalizations.of(context).getText(
                              'blml76mr' /* CORRECTION */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: 'GothamPRO Narrow',
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                ),
                          ),
                          collapsed: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'i06jpqdz' /* Adjust sensor offsets and read... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'GothamPRO Narrow',
                                      color: Color(0x8A000000),
                                      letterSpacing: 0.0,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          expanded: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '4fw2mgbq' /* Flame Sensor */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller: _model
                                              .corFlameSensorTextController,
                                          focusNode:
                                              _model.corFlameSensorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.corFlameSensorTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson130 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'correction.temperature_sensor_t3',
                                                _model
                                                    .corFlameSensorTextController
                                                    .text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson130;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .corFlameSensorTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'n14ca5ay' /* Boiler Temperature Sensor T1 */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.corT1TextController,
                                          focusNode: _model.corT1FocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.corT1TextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson131 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'correction.boiler_temperature_sensor_t1',
                                                _model.corT1TextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson131;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .corT1TextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'rsyuyxnk' /* Temperature Sensor T2 */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.corT2TextController,
                                          focusNode: _model.corT2FocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.corT2TextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson132 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'correction.temperature_sensor_t2',
                                                _model.corT2TextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson132;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .corT2TextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'lazezna7' /* Temperature Sensor T3 */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'GothamPRO Narrow',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.2,
                                        child: TextFormField(
                                          controller:
                                              _model.corT3TextController,
                                          focusNode: _model.corT3FocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.corT3TextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              _model.updatedJson133 =
                                                  await actions.updateJsonPath(
                                                _model.configJson!,
                                                'correction.temperature_sensor_t3',
                                                _model.corT3TextController.text,
                                              );
                                              _model.configJson =
                                                  _model.updatedJson133;
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      fontFamily:
                                                          'GothamPRO Narrow',
                                                      letterSpacing: 0.0,
                                                    ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'GothamPRO Narrow',
                                                letterSpacing: 0.0,
                                              ),
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .corT3TextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 25.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'p7r4846h' /* Additional Stoker Time */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'GothamPRO Narrow',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.2,
                                          child: TextFormField(
                                            controller:
                                                _model.corStokerTextController,
                                            focusNode:
                                                _model.corStokerFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.corStokerTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.updatedJson134 =
                                                    await actions
                                                        .updateJsonPath(
                                                  _model.configJson!,
                                                  'correction.stoker_extention',
                                                  _model.corStokerTextController
                                                      .text,
                                                );
                                                _model.configJson =
                                                    _model.updatedJson134;
                                                safeSetState(() {});

                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            enabled: true,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'GothamPRO Narrow',
                                                        letterSpacing: 0.0,
                                                      ),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'GothamPRO Narrow',
                                                  letterSpacing: 0.0,
                                                ),
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            enableInteractiveSelection: true,
                                            validator: _model
                                                .corStokerTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            expandIcon: Icons.edit,
                            collapseIcon: Icons.edit,
                            iconColor: FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
