// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BatchHiveModelAdapter extends TypeAdapter<BatchHiveModel> {
  @override
  final typeId = 0;

  @override
  BatchHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        default:
          reader.read();
      }
    }
    return BatchHiveModel(
      batchId: field0 as String?,
      name: field1 as String,
      isActive: field2 == null ? true : field2 as bool,
    );
  }

  @override
  void write(BinaryWriter writer, BatchHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.batchId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.isActive);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BatchHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
