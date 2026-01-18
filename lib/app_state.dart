import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _userToken = await secureStorage.getString('ff_userToken') ?? _userToken;
    });
    await _safeInitAsync(() async {
      _customerId =
          await secureStorage.getString('ff_customerId') ?? _customerId;
    });
    await _safeInitAsync(() async {
      _savedEmail =
          await secureStorage.getString('ff_savedEmail') ?? _savedEmail;
    });
    await _safeInitAsync(() async {
      _savedPassword =
          await secureStorage.getString('ff_savedPassword') ?? _savedPassword;
    });
    await _safeInitAsync(() async {
      _isBiometricsEnabled =
          await secureStorage.getBool('ff_isBiometricsEnabled') ??
              _isBiometricsEnabled;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  String _userToken = '';
  String get userToken => _userToken;
  set userToken(String value) {
    _userToken = value;
    secureStorage.setString('ff_userToken', value);
  }

  void deleteUserToken() {
    secureStorage.delete(key: 'ff_userToken');
  }

  String _customerId = '';
  String get customerId => _customerId;
  set customerId(String value) {
    _customerId = value;
    secureStorage.setString('ff_customerId', value);
  }

  void deleteCustomerId() {
    secureStorage.delete(key: 'ff_customerId');
  }

  String _savedEmail = '';
  String get savedEmail => _savedEmail;
  set savedEmail(String value) {
    _savedEmail = value;
    secureStorage.setString('ff_savedEmail', value);
  }

  void deleteSavedEmail() {
    secureStorage.delete(key: 'ff_savedEmail');
  }

  String _savedPassword = '';
  String get savedPassword => _savedPassword;
  set savedPassword(String value) {
    _savedPassword = value;
    secureStorage.setString('ff_savedPassword', value);
  }

  void deleteSavedPassword() {
    secureStorage.delete(key: 'ff_savedPassword');
  }

  bool _isBiometricsEnabled = false;
  bool get isBiometricsEnabled => _isBiometricsEnabled;
  set isBiometricsEnabled(bool value) {
    _isBiometricsEnabled = value;
    secureStorage.setBool('ff_isBiometricsEnabled', value);
  }

  void deleteIsBiometricsEnabled() {
    secureStorage.delete(key: 'ff_isBiometricsEnabled');
  }

  String _tempRecaptchaToken = '';
  String get tempRecaptchaToken => _tempRecaptchaToken;
  set tempRecaptchaToken(String value) {
    _tempRecaptchaToken = value;
  }

  String _tenantId = '';
  String get tenantId => _tenantId;
  set tenantId(String value) {
    _tenantId = value;
  }

  String _ownerType = '';
  String get ownerType => _ownerType;
  set ownerType(String value) {
    _ownerType = value;
  }

  String _ownerId = '';
  String get ownerId => _ownerId;
  set ownerId(String value) {
    _ownerId = value;
  }

  String _parentType = '';
  String get parentType => _parentType;
  set parentType(String value) {
    _parentType = value;
  }

  String _parentID = '';
  String get parentID => _parentID;
  set parentID(String value) {
    _parentID = value;
  }

  String _customerEmail = '';
  String get customerEmail => _customerEmail;
  set customerEmail(String value) {
    _customerEmail = value;
  }

  String _deviceName = '';
  String get deviceName => _deviceName;
  set deviceName(String value) {
    _deviceName = value;
  }

  String _userID = '';
  String get userID => _userID;
  set userID(String value) {
    _userID = value;
  }

  String _userPhone = '';
  String get userPhone => _userPhone;
  set userPhone(String value) {
    _userPhone = value;
  }

  String _customerPhone = '';
  String get customerPhone => _customerPhone;
  set customerPhone(String value) {
    _customerPhone = value;
  }

  bool _serviceRights = false;
  bool get serviceRights => _serviceRights;
  set serviceRights(bool value) {
    _serviceRights = value;
  }

  dynamic _masterConfigJson;
  dynamic get masterConfigJson => _masterConfigJson;
  set masterConfigJson(dynamic value) {
    _masterConfigJson = value;
  }

  String _scannedUID = '';
  String get scannedUID => _scannedUID;
  set scannedUID(String value) {
    _scannedUID = value;
  }

  List<DeviceDetailStruct> _allPartnerDevices = [];
  List<DeviceDetailStruct> get allPartnerDevices => _allPartnerDevices;
  set allPartnerDevices(List<DeviceDetailStruct> value) {
    _allPartnerDevices = value;
  }

  void addToAllPartnerDevices(DeviceDetailStruct value) {
    allPartnerDevices.add(value);
  }

  void removeFromAllPartnerDevices(DeviceDetailStruct value) {
    allPartnerDevices.remove(value);
  }

  void removeAtIndexFromAllPartnerDevices(int index) {
    allPartnerDevices.removeAt(index);
  }

  void updateAllPartnerDevicesAtIndex(
    int index,
    DeviceDetailStruct Function(DeviceDetailStruct) updateFn,
  ) {
    allPartnerDevices[index] = updateFn(_allPartnerDevices[index]);
  }

  void insertAtIndexInAllPartnerDevices(int index, DeviceDetailStruct value) {
    allPartnerDevices.insert(index, value);
  }

  String _Authority = '';
  String get Authority => _Authority;
  set Authority(String value) {
    _Authority = value;
  }

  String _CustomerAuthority = '';
  String get CustomerAuthority => _CustomerAuthority;
  set CustomerAuthority(String value) {
    _CustomerAuthority = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
