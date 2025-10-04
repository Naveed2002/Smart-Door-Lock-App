// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'door_event.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DoorEventAdapter extends TypeAdapter<DoorEvent> {
  @override
  final int typeId = 0;

  @override
  DoorEvent read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DoorEvent(
      status: fields[0] as String,
      timestamp: fields[1] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, DoorEvent obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.status)
      ..writeByte(1)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DoorEventAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
