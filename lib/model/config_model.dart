import 'package:hive/hive.dart';

part 'config_model.g.dart';

@HiveType(typeId: 1)
class ConfigModel extends HiveObject {
  @HiveField(0)
  double h1Size;

  @HiveField(1)
  double h2Size;

  @HiveField(2)
  double pSize;

  @HiveField(3)
  int h1Color;

  @HiveField(4)
  int h2Color;

  @HiveField(5)
  int pColor;

  @HiveField(6)
  int backgroundColor;

  ConfigModel({
    this.h1Size = 24.0,
    this.h2Size = 20.0,
    this.pSize = 16.0,
    this.h1Color = 0xFF000000,
    this.h2Color = 0xFF000000,
    this.pColor = 0xFF000000,
    this.backgroundColor = 0xFFFFFFFF,
  });
}