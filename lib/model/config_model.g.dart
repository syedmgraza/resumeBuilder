// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_model.dart';


class ConfigModelAdapter extends TypeAdapter<ConfigModel> {
  @override
  final int typeId = 1;

  @override
  ConfigModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ConfigModel(
      h1Size: fields[0] as double,
      h2Size: fields[1] as double,
      pSize: fields[2] as double,
      h1Color: fields[3] as int,
      h2Color: fields[4] as int,
      pColor: fields[5] as int,
      backgroundColor: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ConfigModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.h1Size)
      ..writeByte(1)
      ..write(obj.h2Size)
      ..writeByte(2)
      ..write(obj.pSize)
      ..writeByte(3)
      ..write(obj.h1Color)
      ..writeByte(4)
      ..write(obj.h2Color)
      ..writeByte(5)
      ..write(obj.pColor)
      ..writeByte(6)
      ..write(obj.backgroundColor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConfigModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
