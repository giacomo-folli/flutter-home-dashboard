import 'package:supabase_flutter/supabase_flutter.dart';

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

  factory Routine.fromRow(Map<String, dynamic> row) => Routine(
    id: row['id'] as String,
    name: row['name'] as String,
    timeOfDay: row['time_of_day'] as String,
    turnOn: row['action'] == 'turn_on',
    lightsOnly: row['target'] == 'lights',
    enabled: row['enabled'] as bool,
  );

  Map<String, dynamic> toRow() => {
    'name': name,
    'time_of_day': timeOfDay,
    'action': turnOn ? 'turn_on' : 'turn_off',
    'target': lightsOnly ? 'lights' : 'everything',
    'enabled': enabled,
  };

  String get actionLabel =>
      '${turnOn ? 'Turns on' : 'Turns off'} ${lightsOnly ? 'lights' : 'everything'}';
}

SupabaseClient get _db => Supabase.instance.client;

Future<List<Routine>> fetchRoutines() async {
  final rows = await _db
      .from('routines')
      .select()
      .order('time_of_day', ascending: true);
  return [
    for (final row in rows) Routine.fromRow(row),
  ];
}

Future<Routine> insertRoutine(Routine routine) async {
  final row = await _db.from('routines').insert(routine.toRow()).select().single();
  return Routine.fromRow(row);
}

Future<void> updateEnabled(String id, bool enabled) =>
    _db.from('routines').update({'enabled': enabled}).eq('id', id);

Future<void> deleteRoutine(String id) =>
    _db.from('routines').delete().eq('id', id);
