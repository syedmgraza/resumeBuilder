import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive/hive.dart';


import '../model/config_model.dart';

final configBoxProvider = Provider<Box<ConfigModel>>((ref) {

  return Hive.box<ConfigModel>('configBox');
});

final configProvider = StateNotifierProvider<ConfigNotifier, ConfigModel>((ref) {

  final box = ref.watch(configBoxProvider);


  if (!box.containsKey('config')) {
    box.put(
      'config',
      ConfigModel(
        h1Size: 28,
        h2Size: 18,
        pSize: 16,
        h1Color: Colors.black.value,
        h2Color: Colors.black87.value,
        pColor: Colors.black87.value,
        backgroundColor: Colors.white.value,
      ),
    );
  }

  return ConfigNotifier(box);
});

class ConfigNotifier extends StateNotifier<ConfigModel> {
  final Box<ConfigModel> box;


  ConfigNotifier(this.box) : super(box.get('config')!);


  ConfigModel _createNewState({
    double? h1Size,
    double? h2Size,
    double? pSize,
    int? h1Color,
    int? h2Color,
    int? pColor,
    int? backgroundColor,
  }) {
    return ConfigModel(
      h1Size: h1Size ?? state.h1Size,
      h2Size: h2Size ?? state.h2Size,
      pSize: pSize ?? state.pSize,
      h1Color: h1Color ?? state.h1Color,
      h2Color: h2Color ?? state.h2Color,
      pColor: pColor ?? state.pColor,
      backgroundColor: backgroundColor ?? state.backgroundColor,
    );
  }

  void _saveAndEmit(ConfigModel newConfig) {
    box.put('config', newConfig);
    state = newConfig;
  }

  void updateH1Size(double v) {
    _saveAndEmit(_createNewState(h1Size: v));
  }

  void updateH1Color(Color c) {
    _saveAndEmit(_createNewState(h1Color: c.value));
  }

  void updateH2Size(double v) {
    _saveAndEmit(_createNewState(h2Size: v));
  }

  void updateH2Color(Color c) {
    _saveAndEmit(_createNewState(h2Color: c.value));
  }

  void updatePSize(double v) {
    _saveAndEmit(_createNewState(pSize: v));
  }

  void updatePColor(Color c) {
    _saveAndEmit(_createNewState(pColor: c.value));
  }

  void updateBackground(Color c) {
    _saveAndEmit(_createNewState(backgroundColor: c.value));
  }

  void resetDefaults() {
    final defaults = ConfigModel(
      h1Size: 28,
      h2Size: 18,
      pSize: 16,
      h1Color: Colors.black.value,
      h2Color: Colors.black87.value,
      pColor: Colors.black87.value,
      backgroundColor: Colors.white.value,
    );
    _saveAndEmit(defaults);
  }
}