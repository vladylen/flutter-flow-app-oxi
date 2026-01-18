// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DeviceDetailStruct extends BaseStruct {
  DeviceDetailStruct({
    IdStruct? id,
    int? createdTime,
    String? name,
    String? type,
    String? label,
    int? version,
    bool? active,
    String? ownerName,
    EntityIdStruct? deviceProfileId,
    EntityIdStruct? tenantId,
    EntityIdStruct? ownerId,
  })  : _id = id,
        _createdTime = createdTime,
        _name = name,
        _type = type,
        _label = label,
        _version = version,
        _active = active,
        _ownerName = ownerName,
        _deviceProfileId = deviceProfileId,
        _tenantId = tenantId,
        _ownerId = ownerId;

  // "id" field.
  IdStruct? _id;
  IdStruct get id => _id ?? IdStruct();
  set id(IdStruct? val) => _id = val;

  void updateId(Function(IdStruct) updateFn) {
    updateFn(_id ??= IdStruct());
  }

  bool hasId() => _id != null;

  // "createdTime" field.
  int? _createdTime;
  int get createdTime => _createdTime ?? 0;
  set createdTime(int? val) => _createdTime = val;

  void incrementCreatedTime(int amount) => createdTime = createdTime + amount;

  bool hasCreatedTime() => _createdTime != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '--';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '--';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "label" field.
  String? _label;
  String get label => _label ?? '--';
  set label(String? val) => _label = val;

  bool hasLabel() => _label != null;

  // "version" field.
  int? _version;
  int get version => _version ?? 1;
  set version(int? val) => _version = val;

  void incrementVersion(int amount) => version = version + amount;

  bool hasVersion() => _version != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  set active(bool? val) => _active = val;

  bool hasActive() => _active != null;

  // "ownerName" field.
  String? _ownerName;
  String get ownerName => _ownerName ?? '--';
  set ownerName(String? val) => _ownerName = val;

  bool hasOwnerName() => _ownerName != null;

  // "deviceProfileId" field.
  EntityIdStruct? _deviceProfileId;
  EntityIdStruct get deviceProfileId => _deviceProfileId ?? EntityIdStruct();
  set deviceProfileId(EntityIdStruct? val) => _deviceProfileId = val;

  void updateDeviceProfileId(Function(EntityIdStruct) updateFn) {
    updateFn(_deviceProfileId ??= EntityIdStruct());
  }

  bool hasDeviceProfileId() => _deviceProfileId != null;

  // "tenantId" field.
  EntityIdStruct? _tenantId;
  EntityIdStruct get tenantId => _tenantId ?? EntityIdStruct();
  set tenantId(EntityIdStruct? val) => _tenantId = val;

  void updateTenantId(Function(EntityIdStruct) updateFn) {
    updateFn(_tenantId ??= EntityIdStruct());
  }

  bool hasTenantId() => _tenantId != null;

  // "ownerId" field.
  EntityIdStruct? _ownerId;
  EntityIdStruct get ownerId => _ownerId ?? EntityIdStruct();
  set ownerId(EntityIdStruct? val) => _ownerId = val;

  void updateOwnerId(Function(EntityIdStruct) updateFn) {
    updateFn(_ownerId ??= EntityIdStruct());
  }

  bool hasOwnerId() => _ownerId != null;

  static DeviceDetailStruct fromMap(Map<String, dynamic> data) =>
      DeviceDetailStruct(
        id: data['id'] is IdStruct
            ? data['id']
            : IdStruct.maybeFromMap(data['id']),
        createdTime: castToType<int>(data['createdTime']),
        name: data['name'] as String?,
        type: data['type'] as String?,
        label: data['label'] as String?,
        version: castToType<int>(data['version']),
        active: data['active'] as bool?,
        ownerName: data['ownerName'] as String?,
        deviceProfileId: data['deviceProfileId'] is EntityIdStruct
            ? data['deviceProfileId']
            : EntityIdStruct.maybeFromMap(data['deviceProfileId']),
        tenantId: data['tenantId'] is EntityIdStruct
            ? data['tenantId']
            : EntityIdStruct.maybeFromMap(data['tenantId']),
        ownerId: data['ownerId'] is EntityIdStruct
            ? data['ownerId']
            : EntityIdStruct.maybeFromMap(data['ownerId']),
      );

  static DeviceDetailStruct? maybeFromMap(dynamic data) => data is Map
      ? DeviceDetailStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id?.toMap(),
        'createdTime': _createdTime,
        'name': _name,
        'type': _type,
        'label': _label,
        'version': _version,
        'active': _active,
        'ownerName': _ownerName,
        'deviceProfileId': _deviceProfileId?.toMap(),
        'tenantId': _tenantId?.toMap(),
        'ownerId': _ownerId?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.DataStruct,
        ),
        'createdTime': serializeParam(
          _createdTime,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'label': serializeParam(
          _label,
          ParamType.String,
        ),
        'version': serializeParam(
          _version,
          ParamType.int,
        ),
        'active': serializeParam(
          _active,
          ParamType.bool,
        ),
        'ownerName': serializeParam(
          _ownerName,
          ParamType.String,
        ),
        'deviceProfileId': serializeParam(
          _deviceProfileId,
          ParamType.DataStruct,
        ),
        'tenantId': serializeParam(
          _tenantId,
          ParamType.DataStruct,
        ),
        'ownerId': serializeParam(
          _ownerId,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static DeviceDetailStruct fromSerializableMap(Map<String, dynamic> data) =>
      DeviceDetailStruct(
        id: deserializeStructParam(
          data['id'],
          ParamType.DataStruct,
          false,
          structBuilder: IdStruct.fromSerializableMap,
        ),
        createdTime: deserializeParam(
          data['createdTime'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        label: deserializeParam(
          data['label'],
          ParamType.String,
          false,
        ),
        version: deserializeParam(
          data['version'],
          ParamType.int,
          false,
        ),
        active: deserializeParam(
          data['active'],
          ParamType.bool,
          false,
        ),
        ownerName: deserializeParam(
          data['ownerName'],
          ParamType.String,
          false,
        ),
        deviceProfileId: deserializeStructParam(
          data['deviceProfileId'],
          ParamType.DataStruct,
          false,
          structBuilder: EntityIdStruct.fromSerializableMap,
        ),
        tenantId: deserializeStructParam(
          data['tenantId'],
          ParamType.DataStruct,
          false,
          structBuilder: EntityIdStruct.fromSerializableMap,
        ),
        ownerId: deserializeStructParam(
          data['ownerId'],
          ParamType.DataStruct,
          false,
          structBuilder: EntityIdStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'DeviceDetailStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DeviceDetailStruct &&
        id == other.id &&
        createdTime == other.createdTime &&
        name == other.name &&
        type == other.type &&
        label == other.label &&
        version == other.version &&
        active == other.active &&
        ownerName == other.ownerName &&
        deviceProfileId == other.deviceProfileId &&
        tenantId == other.tenantId &&
        ownerId == other.ownerId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        createdTime,
        name,
        type,
        label,
        version,
        active,
        ownerName,
        deviceProfileId,
        tenantId,
        ownerId
      ]);
}

DeviceDetailStruct createDeviceDetailStruct({
  IdStruct? id,
  int? createdTime,
  String? name,
  String? type,
  String? label,
  int? version,
  bool? active,
  String? ownerName,
  EntityIdStruct? deviceProfileId,
  EntityIdStruct? tenantId,
  EntityIdStruct? ownerId,
}) =>
    DeviceDetailStruct(
      id: id ?? IdStruct(),
      createdTime: createdTime,
      name: name,
      type: type,
      label: label,
      version: version,
      active: active,
      ownerName: ownerName,
      deviceProfileId: deviceProfileId ?? EntityIdStruct(),
      tenantId: tenantId ?? EntityIdStruct(),
      ownerId: ownerId ?? EntityIdStruct(),
    );
