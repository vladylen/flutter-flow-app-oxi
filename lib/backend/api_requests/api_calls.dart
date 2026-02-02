import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start ThingsBoard Group Code

class ThingsBoardGroup {
  static String getBaseUrl() => 'https://rc.oxi.ua';
  static Map<String, String> headers = {};
  static LoginCall loginCall = LoginCall();
  static GetUserInfoCall getUserInfoCall = GetUserInfoCall();
  static GetCustomerDevicesCall getCustomerDevicesCall =
      GetCustomerDevicesCall();
  static GetLatestTelemetryCall getLatestTelemetryCall =
      GetLatestTelemetryCall();
  static ClaimDeviceCall claimDeviceCall = ClaimDeviceCall();
  static RegisterUserCall registerUserCall = RegisterUserCall();
  static ResetPasswordCall resetPasswordCall = ResetPasswordCall();
  static UnclaimDeviceCall unclaimDeviceCall = UnclaimDeviceCall();
  static UpdateDeviceCall updateDeviceCall = UpdateDeviceCall();
  static GetCustomerInfoCall getCustomerInfoCall = GetCustomerInfoCall();
  static UpdateServiceRightsCall updateServiceRightsCall =
      UpdateServiceRightsCall();
  static GetAttributesCall getAttributesCall = GetAttributesCall();
  static UpdateCustomerFullCall updateCustomerFullCall =
      UpdateCustomerFullCall();
  static RpcGetConfigCall rpcGetConfigCall = RpcGetConfigCall();
  static RpcSaveConfigCall rpcSaveConfigCall = RpcSaveConfigCall();
  static SaveCustomerCall saveCustomerCall = SaveCustomerCall();
  static AssignDeviceToCustomerCall assignDeviceToCustomerCall =
      AssignDeviceToCustomerCall();
  static CreatePartnerCall createPartnerCall = CreatePartnerCall();
  static RenameDeviceCall renameDeviceCall = RenameDeviceCall();
}

class LoginCall {
  Future<ApiCallResponse> call({
    String? username = '',
    String? password = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "username": "${escapeStringForJson(username)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Login',
      apiUrl: '${baseUrl}/api/auth/login',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? authToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.token''',
      ));
  String? refreshToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.refreshToken''',
      ));
}

class GetUserInfoCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get User Info',
      apiUrl: '${baseUrl}/api/auth/user',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? myCustomerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.customerId.id''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.firstName''',
      ));
  String? mytenantid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.tenantId.id''',
      ));
  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
  String? userphone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phone''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  String? ownerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ownerId.id''',
      ));
  String? ownerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ownerId.entityType''',
      ));
  String? authority(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authority''',
      ));
}

class GetCustomerDevicesCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? customerId = '',
    int? timestamp = 0,
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Customer Devices',
      apiUrl: '${baseUrl}/api/customer/${customerId}/deviceInfos',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {
        'pageSize': 100,
        'page': 0,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class GetLatestTelemetryCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? deviceId = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Latest Telemetry',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/values/timeseries',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {
        'keys':
            "c_set_boiler_temp,c_set_dhw_temp,e_alarm,e_mode,fw_state,i_boilertemp,i_dhwtemp,i_exhauster,i_fan1,i_fan2,i_fluegastemp,i_fuel,i_ignition,i_photo,i_pwr,i_runtime,i_stokertemp,i_wifi,c_dhw_desinfection,c_dhw_hyst,c_fuel,c_priority,c_pwr_lvl,i_clean,i_ignitor,i_outdoortemp,i_output2,i_panelversion,i_procversion,i_stocker,i_thermostat_co2,i_thermostat_rt,i_wifiversion,target_sw_version,target_fw_version,i_feeder,i_boilerpump,",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? setBoilerTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_set_boiler_temp[:].value''',
      ));
  String? setDhwTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_set_dhw_temp[:].value''',
      ));
  String? eAlarm(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.e_alarm[:].value''',
      ));
  String? eMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.e_mode[:].value''',
      ));
  String? boilerTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_boilertemp[:].value''',
      ));
  String? dhwTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_dhwtemp[:].value''',
      ));
  String? iFan1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_fan1[:].value''',
      ));
  String? iFan2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_fan2[:].value''',
      ));
  String? iFlueGasTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_fluegastemp[:].value''',
      ));
  String? iFuel(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_fuel[:].value''',
      ));
  String? iIgnition(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_ignition[:].value''',
      ));
  String? iPhoto(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_photo[:].value''',
      ));
  String? iPower(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_pwr[:].value''',
      ));
  String? iRuntime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_runtime[:].value''',
      ));
  String? iStokerTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_stokertemp[:].value''',
      ));
  String? iWiFilvl(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_wifi[:].value''',
      ));
  String? cDhwDesinfection(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_dhw_desinfection[:].value''',
      ));
  String? cDhwHysteresys(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_dhw_hyst[:].value''',
      ));
  String? cFuel(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_fuel[:].value''',
      ));
  String? cPriority(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_priority[:].value''',
      ));
  String? cPwrLvl(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.c_pwr_lvl[:].value''',
      ));
  String? iClean(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_clean[:].value''',
      ));
  String? iIgnitor(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_ignitor[:].value''',
      ));
  String? iOutdoorTemp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_outdoortemp[:].value''',
      ));
  String? iOutput2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_output2[:].value''',
      ));
  String? iPanelVersion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_panelversion[:].value''',
      ));
  String? iProcVersion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_procversion[:].value''',
      ));
  String? iStoker(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_stocker[:].value''',
      ));
  String? iThermostatCo2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_thermostat_co2[:].value''',
      ));
  String? iThermostatRt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_thermostat_rt[:].value''',
      ));
  String? iWiFiVersion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_wifiversion[:].value''',
      ));
  String? targetProcVersion(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.target_sw_version[:].value''',
      ));
  String? targetWiFiversion(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.target_fw_version[:].value''',
      ));
  String? iFeeder(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_feeder[:].value''',
      ));
  String? iExhauster(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_exhauster[:].value''',
      ));
  String? iBoilerpump(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.i_boilerpump[:].value''',
      ));
}

class ClaimDeviceCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? devName = '',
    String? key = '',
    String? customerId = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "deviceName": "${escapeStringForJson(devName)}",
  "claimingKey": "${escapeStringForJson(key)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Claim Device',
      apiUrl: '${baseUrl}/api/oxi/claim/${customerId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RegisterUserCall {
  Future<ApiCallResponse> call({
    String? firstName = '',
    String? lastName = '',
    String? email = '',
    String? capchatoken = '',
    String? pass = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "fields": {
    "FIRST_NAME": "${escapeStringForJson(firstName)}",
    "LAST_NAME": "${escapeStringForJson(lastName)}",
    "EMAIL": "${escapeStringForJson(email)}",
    "PASSWORD": "${escapeStringForJson(pass)}"
  },
  "recaptchaResponse": "${escapeStringForJson(capchatoken)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Register User',
      apiUrl: '${baseUrl}/api/noauth/signup',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ResetPasswordCall {
  Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'ResetPassword',
      apiUrl: '${baseUrl}/api/noauth/resetPasswordByEmail',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UnclaimDeviceCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'UnclaimDevice',
      apiUrl: '${baseUrl}/api/oxi/unclaim/${deviceId}',
      callType: ApiCallType.DELETE,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateDeviceCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? newName = '',
    String? newLabel = '',
    String? newType = '',
    String? profileId = '',
    String? deviceId = '',
    String? customerId = '',
    String? tenantId = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": {
    "entityType": "DEVICE",
    "id": "${escapeStringForJson(deviceId)}"
  },
  "name": "${escapeStringForJson(newName)}",
  "label": "${escapeStringForJson(newLabel)}",
  "type": "${escapeStringForJson(newType)}",
  "deviceProfileId": {
    "entityType": "DEVICE_PROFILE",
    "id": "${escapeStringForJson(profileId)}"
  },
  "tenantId": {
    "entityType": "TENANT",
    "id": "${escapeStringForJson(tenantId)}"
  },
  "customerId": {
    "entityType": "CUSTOMER",
    "id": "${escapeStringForJson(customerId)}"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateDevice',
      apiUrl: '${baseUrl}/api/device',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCustomerInfoCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetCustomerInfo',
      apiUrl: '${baseUrl}/api/customer/${customerId}',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? tenantID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.tenantId.id''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  String? customerEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
  String? customerOwner(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ownerId.id''',
      ));
  String? customerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.id.id''',
      ));
  String? customerCity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.city''',
      ));
  String? customerAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.address''',
      ));
  String? customerTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.title''',
      ));
  String? customerPhone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phone''',
      ));
  String? customerZIP(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.zip''',
      ));
  String? customeCountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country''',
      ));
  String? ownerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ownerId.entityType''',
      ));
}

class UpdateServiceRightsCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? token = '',
    bool? servicestatus,
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "hasServicePermissions": ${servicestatus}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'updateServiceRights',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/CUSTOMER/${customerId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetAttributesCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetAttributes',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/CUSTOMER/${customerId}/values/attributes/SERVER_SCOPE',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? servicePermission(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$[1].value''',
      ));
}

class UpdateCustomerFullCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? tenantId = '',
    String? name = '',
    String? email = '',
    String? phone = '',
    String? country = '',
    String? city = '',
    String? address = '',
    String? zip = '',
    String? token = '',
    String? ownerType = '',
    String? ownerId = '',
    String? parentType = '',
    String? parentId = '',
    String? title = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": {
    "entityType": "CUSTOMER",
    "id": "${escapeStringForJson(customerId)}"
  },
  "tenantId": {
    "entityType": "TENANT",
    "id": "${escapeStringForJson(tenantId)}"
  },
  "ownerId": {
    "entityType": "${escapeStringForJson(ownerType)}",
    "id": "${escapeStringForJson(ownerId)}"
  },
  "parentCustomerId": {
    "entityType": "${escapeStringForJson(parentType)}",
    "id": "${escapeStringForJson(parentId)}"
  },
  "customerId": {
    "entityType": "${escapeStringForJson(parentType)}",
    "id": "${escapeStringForJson(parentId)}"
  },
  "name": "${escapeStringForJson(name)}",
  "title": "${escapeStringForJson(title)}",
  "email": "${escapeStringForJson(email)}",
  "phone": "${escapeStringForJson(phone)}",
  "country": "${escapeStringForJson(country)}",
  "city": "${escapeStringForJson(city)}",
  "address": "${escapeStringForJson(address)}",
  "zip": "${escapeStringForJson(zip)}",
  "additionalInfo": {
    "description": "",
    "allowWhiteLabeling": true
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateCustomerFull',
      apiUrl: '${baseUrl}/api/customer',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RpcGetConfigCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "method": "GetServiceConfiguration",
  "params": {
    "getServiceConfiguration": true
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RpcGetConfig',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic fullConfig(dynamic response) => getJsonField(
        response,
        r'''$.serviceConfiguration''',
      );
}

class RpcSaveConfigCall {
  Future<ApiCallResponse> call({
    dynamic configJsonJson,
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final configJson = _serializeJson(configJsonJson);
    final ffApiRequestBody = '''
{
  "method": "uploadDeviceServiceConfiguration",
  "params": {
    "serviceConfiguration": ${configJson}
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RpcSaveConfig',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SaveCustomerCall {
  Future<ApiCallResponse> call({
    dynamic customerJsonJson,
    String? token = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final customerJson = _serializeJson(customerJsonJson);
    final ffApiRequestBody = '''
${customerJson}''';
    return ApiManager.instance.makeApiCall(
      callName: 'saveCustomer',
      apiUrl: '${baseUrl}/api/customer',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AssignDeviceToCustomerCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? customerId = '',
    String? deviceName = '',
    String? claimingKey = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "deviceName": "${escapeStringForJson(deviceName)}",
  "claimingKey": "${escapeStringForJson(claimingKey)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'assignDeviceToCustomer',
      apiUrl: '${baseUrl}/api/oxi/claim/${customerId}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CreatePartnerCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? parentCustomerId = '',
    String? name = '',
    String? email = '',
    String? city = '',
    String? address = '',
    String? type = '',
    bool? service,
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "type": "${escapeStringForJson(type)}",
  "city": "${escapeStringForJson(city)}",
  "address": "${escapeStringForJson(address)}",
  "user": {
    "activateEmail": true,
    "email": "${escapeStringForJson(email)}"
  },
  "servicePermissions": ${service}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'createPartner',
      apiUrl: '${baseUrl}/api/oxi/customer/create/${parentCustomerId}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RenameDeviceCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? deviceId = '',
    String? customerId = '',
    String? tenantId = '',
    String? name = '',
    String? label = '',
    String? type = '',
  }) async {
    final baseUrl = ThingsBoardGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": {
    "entityType": "DEVICE",
    "id": "${escapeStringForJson(deviceId)}"
  },
  "customerId": {
    "entityType": "CUSTOMER",
    "id": "${escapeStringForJson(customerId)}"
  },
  "tenantId": {
    "entityType": "TENANT",
    "id": "${escapeStringForJson(tenantId)}"
  },
  "name": "${escapeStringForJson(name)}",
  "label": "${escapeStringForJson(label)}",
  "type": "${escapeStringForJson(type)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Rename Device',
      apiUrl: '${baseUrl}/api/device',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End ThingsBoard Group Code

/// Start HomeScreen Group Code

class HomeScreenGroup {
  static String getBaseUrl({
    String? token = '',
  }) =>
      'https://rc.oxi.ua';
  static Map<String, String> headers = {
    'X-Authorization': 'Bearer [token]',
    'Content-Type': 'application/json',
  };
  static SetBoilerTempCall setBoilerTempCall = SetBoilerTempCall();
  static StartStopBoilerCall startStopBoilerCall = StartStopBoilerCall();
  static SetDHWTempCall setDHWTempCall = SetDHWTempCall();
  static SetPowerLevelCall setPowerLevelCall = SetPowerLevelCall();
  static SetDHWHystCall setDHWHystCall = SetDHWHystCall();
  static SetPriorityCall setPriorityCall = SetPriorityCall();
  static SetFuelCall setFuelCall = SetFuelCall();
  static SetDisinfectionCall setDisinfectionCall = SetDisinfectionCall();
  static GetPwrLvlPriorityFuelCall getPwrLvlPriorityFuelCall =
      GetPwrLvlPriorityFuelCall();
  static GetNotificationSettingsCall getNotificationSettingsCall =
      GetNotificationSettingsCall();
  static UpdateNotificationSettingsCall updateNotificationSettingsCall =
      UpdateNotificationSettingsCall();
  static RebootDeviceCall rebootDeviceCall = RebootDeviceCall();
  static UpdateWiFiModuleCall updateWiFiModuleCall = UpdateWiFiModuleCall();
  static UpdateSTMModuleCall updateSTMModuleCall = UpdateSTMModuleCall();
  static UpdateCustomerSettingsCall updateCustomerSettingsCall =
      UpdateCustomerSettingsCall();
}

class SetBoilerTempCall {
  Future<ApiCallResponse> call({
    int? targetTemp,
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "SetTargetBoilerTemperature",
  "params": {
    "target_temperature": ${targetTemp}
  },
  "persistent": false,
  "timeout": 5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetBoilerTemp',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class StartStopBoilerCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    int? stateValue,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "start",
  "params": {
    "start": ${stateValue}
  },
  "persistent": false,
  "timeout": 5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'StartStopBoiler',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetDHWTempCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    int? targetTemp,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "SetTargetDWHTemperature",
  "params": {
    "target_temperature": ${targetTemp}
  },
  "persistent": false,
  "timeout": 5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetDHWTemp',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetPowerLevelCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    int? level,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "c_pwr_lvl": ${level}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetPowerLevel',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetDHWHystCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    int? level,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "c_dhw_hyst": ${level}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetDHWHyst',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetPriorityCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? level = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "c_priority": "${escapeStringForJson(level)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetPriority',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetFuelCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? level = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "c_fuel": "${escapeStringForJson(level)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetFuel',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetDisinfectionCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    int? level,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "c_dhw_desinfection": ${level}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SetDisinfection',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/SERVER_SCOPE',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetPwrLvlPriorityFuelCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'getPwrLvlPriorityFuel',
      apiUrl:
          '${baseUrl}/api/plugins/telemetry/DEVICE/${deviceId}/values/attributes/SERVER_SCOPE',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {
        'keys': "c_pwr_lvl,c_priority,c_fuel,c_dhw_hyst,c_dhw_desinfection,",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetNotificationSettingsCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetNotificationSettings',
      apiUrl: '${baseUrl}/api/oxi/notification/settings',
      callType: ApiCallType.GET,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? emailNotifStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.emailEnabled''',
      ));
  bool? waNotifStatus(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.whatsAppEnabled''',
      ));
}

class UpdateNotificationSettingsCall {
  Future<ApiCallResponse> call({
    String? phone = '',
    bool? emailEnabled,
    bool? whatsAppEnabled,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "phone": "${escapeStringForJson(phone)}",
  "emailEnabled": ${emailEnabled},
  "whatsAppEnabled": ${whatsAppEnabled}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateNotificationSettings',
      apiUrl: '${baseUrl}/api/oxi/notification/settings',
      callType: ApiCallType.PUT,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RebootDeviceCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "reboot",
  "params": {},
  "persistent": false,
  "timeout": 5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RebootDevice',
      apiUrl: '${baseUrl}/api/rpc/twoway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateWiFiModuleCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "updateCommModule",
  "params": {},
  "timeout": 5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateWiFiModule',
      apiUrl: '${baseUrl}/api/rpc/oneway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateSTMModuleCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
"method":"stmUpdate",
"params":{"action":"light"},
"timeout":5000
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateSTMModule',
      apiUrl: '${baseUrl}/api/rpc/oneway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateCustomerSettingsCall {
  Future<ApiCallResponse> call({
    String? deviceId = '',
    String? param = '',
    int? value,
    String? token = '',
  }) async {
    final baseUrl = HomeScreenGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "method": "Customer_settings",
  "params": {
    "${escapeStringForJson(param)}": ${value}
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateCustomerSettings',
      apiUrl: '${baseUrl}/api/rpc/oneway/${deviceId}',
      callType: ApiCallType.POST,
      headers: {
        'X-Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End HomeScreen Group Code

class FindAllDevicesCall {
  static Future<ApiCallResponse> call({
    String? rootCustomerId = '',
    String? token = '',
  }) async {
    final ffApiRequestBody = '''
{
  "entityFilter": {
    "type": "relationsQuery",
    "rootEntity": {
      "entityType": "CUSTOMER",
      "id": "${escapeStringForJson(rootCustomerId)}"
    },
    "direction": "FROM",
    "maxLevel": 5,
    "fetchLastLevelOnly": false,
    "filters": [
      {
        "relationType": null,
        "entityTypes": [
          "DEVICE"
        ]
      }
    ]
  },
  "pageLink": {
    "page": 0,
    "pageSize": 100,
    "sortOrder": {
      "key": {
        "type": "ENTITY_FIELD",
        "key": "createdTime"
      },
      "direction": "DESC"
    }
  },
  "entityFields": [
    {
      "type": "ENTITY_FIELD",
      "key": "name"
    },
    {
      "type": "ENTITY_FIELD",
      "key": "createdTime"
    }
  ],
  "latestValues": [
    {
      "type": "SERVER_ATTRIBUTE",
      "key": "ownerName"
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'findAllDevices',
      apiUrl: 'https://rc.oxi.ua/api/entitiesQuery/find',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? dataList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  static List<String>? ids(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].entityId.id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? names(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].latest.ENTITY_FIELD.name.value''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? labels(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].latest.ENTITY_FIELD.label.value''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetAllCustomersInfoCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? customerId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'getAllCustomersInfo',
      apiUrl: 'https://rc.oxi.ua/api/customerInfos/all',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {
        'pageSize': 1000,
        'page': 0,
        'includeCustomers': true,
        'sortProperty': "title",
        'sortOrder': "ASC",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
