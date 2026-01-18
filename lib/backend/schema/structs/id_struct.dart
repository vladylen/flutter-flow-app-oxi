// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IdStruct extends BaseStruct {
  IdStruct({
    String? entityType,
    String? id,
  })  : _entityType = entityType,
        _id = id;

  // "entityType" field.
  String? _entityType;
  String get entityType => _entityType ?? '';
  set entityType(String? val) => _entityType = val;

  bool hasEntityType() => _entityType != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  static IdStruct fromMap(Map<String, dynamic> data) => IdStruct(
        entityType: data['entityType'] as String?,
        id: data['id'] as String?,
      );

  static IdStruct? maybeFromMap(dynamic data) =>
      data is Map ? IdStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'entityType': _entityType,
        'id': _id,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'entityType': serializeParam(
          _entityType,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
      }.withoutNulls;

  static IdStruct fromSerializableMap(Map<String, dynamic> data) => IdStruct(
        entityType: deserializeParam(
          data['entityType'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'IdStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is IdStruct &&
        entityType == other.entityType &&
        id == other.id;
  }

  @override
  int get hashCode => const ListEquality().hash([entityType, id]);
}

IdStruct createIdStruct({
  String? entityType,
  String? id,
}) =>
    IdStruct(
      entityType: entityType,
      id: id,
    );
