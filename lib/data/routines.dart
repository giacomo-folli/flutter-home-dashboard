import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class Routine {
  final String id;
  final String name;
  final String timeOfDay; // "HH:mm", 24h
  final bool turnOn;
  final bool lightsOnly;
  final bool enabled;

  const Routine({
    required this.id,
    required this.name,
    required this.timeOfDay,
    required this.turnOn,
    required this.lightsOnly,
    required this.enabled,
  });

  Routine copyWith({bool? enabled}) => Routine(
    id: id,
    name: name,
    timeOfDay: timeOfDay,
    turnOn: turnOn,
    lightsOnly: lightsOnly,
    enabled: enabled ?? this.enabled,
  );

  factory Routine.fromJson(Map<String, dynamic> json) => Routine(
    id: json['id'] as String,
    name: json['name'] as String,
    timeOfDay: json['timeOfDay'] as String,
    turnOn: json['turnOn'] as bool,
    lightsOnly: json['lightsOnly'] as bool,
    enabled: json['enabled'] as bool,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'timeOfDay': timeOfDay,
    'turnOn': turnOn,
    'lightsOnly': lightsOnly,
    'enabled': enabled,
  };

  String get actionLabel =>
      '${turnOn ? 'Turns on' : 'Turns off'} ${lightsOnly ? 'lights' : 'everything'}';
}

const _storageKey = 'routines';

Future<List<Routine>> fetchRoutines() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_storageKey);
  if (raw == null || raw.isEmpty) return [];
  final decoded = jsonDecode(raw) as List<dynamic>;
  return [
    for (final item in decoded) Routine.fromJson(item as Map<String, dynamic>),
  ]..sort((a, b) => a.timeOfDay.compareTo(b.timeOfDay));
}

Future<void> _saveAll(List<Routine> routines) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(
    _storageKey,
    jsonEncode([for (final r in routines) r.toJson()]),
  );
}

Future<Routine> insertRoutine(Routine routine) async {
  final routines = await fetchRoutines();
  final withId = routine.copyWithId(
    routine.id.isEmpty ? DateTime.now().microsecondsSinceEpoch.toString() : routine.id,
  );
  await _saveAll([...routines, withId]);
  return withId;
}

Future<void> updateEnabled(String id, bool enabled) async {
  final routines = await fetchRoutines();
  await _saveAll([
    for (final r in routines) if (r.id == id) r.copyWith(enabled: enabled) else r,
  ]);
}

Future<void> deleteRoutine(String id) async {
  final routines = await fetchRoutines();
  await _saveAll([for (final r in routines) if (r.id != id) r]);
}

extension on Routine {
  Routine copyWithId(String id) => Routine(
    id: id,
    name: name,
    timeOfDay: timeOfDay,
    turnOn: turnOn,
    lightsOnly: lightsOnly,
    enabled: enabled,
  );
}
