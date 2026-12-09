import 'package:flutter/foundation.dart';
import 'package:inspo/data/devices.dart';

class DeviceStore extends ChangeNotifier {
  List<SmartDevice> _devices = List.of(defaultDevices);

  List<SmartDevice> get devices => List.unmodifiable(_devices);

  int get activeCount => _devices.where((d) => d.isOn).length;

  void toggle(String name, bool value) {
    _devices = [
      for (final d in _devices)
        if (d.name == name) d.copyWith(isOn: value) else d,
    ];
    notifyListeners();
  }

  void setAll(List<SmartDevice> devices) {
    _devices = List.of(devices);
    notifyListeners();
  }

  void applyToLights(bool isOn) {
    _devices = [
      for (final d in _devices)
        if (_isLight(d)) d.copyWith(isOn: isOn) else d,
    ];
    notifyListeners();
  }

  void applyToAll(bool isOn) {
    _devices = [for (final d in _devices) d.copyWith(isOn: isOn)];
    notifyListeners();
  }

  bool _isLight(SmartDevice d) =>
      d.name.toLowerCase().contains('light');
}
