// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EntityIdStruct extends BaseStruct {
  EntityIdStruct({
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

  static EntityIdStruct fromMap(Map<String, dynamic> data) => EntityIdStruct(
        entityType: data['entityType'] as String?,
        id: data['id'] as String?,
      );

  static EntityIdStruct? maybeFromMap(dynamic data) =>
      data is Map ? EntityIdStruct.fromMap(data.cast<String, dynamic>()) : null;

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

  static EntityIdStruct fromSerializableMap(Map<String, dynamic> data) =>
      EntityIdStruct(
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
  String toString() => 'EntityIdStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EntityIdStruct &&
        entityType == other.entityType &&
        id == other.id;
  }

  @override
  int get hashCode => const ListEquality().hash([entityType, id]);
}

EntityIdStruct createEntityIdStruct({
  String? entityType,
  String? id,
}) =>
    EntityIdStruct(
      entityType: entityType,
      id: id,
    );
