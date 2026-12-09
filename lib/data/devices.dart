import 'package:flutter/material.dart';

class SmartDevice {
  final String name;
  final IconData icon;
  final bool isOn;

  const SmartDevice({
    required this.name,
    required this.icon,
    required this.isOn,
  });

  SmartDevice copyWith({bool? isOn}) =>
      SmartDevice(name: name, icon: icon, isOn: isOn ?? this.isOn);
}

const defaultDevices = [
  SmartDevice(name: 'Light', icon: Icons.lightbulb_outline, isOn: true),
  SmartDevice(name: 'Air con', icon: Icons.ac_unit, isOn: false),
  SmartDevice(name: 'TV', icon: Icons.tv_outlined, isOn: false),
  SmartDevice(name: 'Fan', icon: Icons.air, isOn: true),
  SmartDevice(name: 'Speaker', icon: Icons.speaker_outlined, isOn: false),
  SmartDevice(name: 'Camera', icon: Icons.videocam_outlined, isOn: false),
];
