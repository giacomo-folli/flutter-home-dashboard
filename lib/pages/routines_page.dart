import 'package:flutter/material.dart';
import 'package:inspo/data/device_store.dart';
import 'package:inspo/data/routines.dart';
import 'package:inspo/theme.dart';

class RoutinesPage extends StatefulWidget {
  final DeviceStore store;

  const RoutinesPage({super.key, required this.store});

  @override
  State<RoutinesPage> createState() => _RoutinesPageState();
}

class _RoutinesPageState extends State<RoutinesPage> {
  List<Routine>? _routines;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final routines = await fetchRoutines();
      if (!mounted) return;
      setState(() {
        _routines = routines;
        _error = null;
      });
      _runDueRoutines(routines);
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = 'Could not load routines. Check your connection.');
    }
  }

  // Runs any enabled routine whose time has already passed today, marking it
  // done so it fires once per day. Tracking is per app session; while the app
  // is closed, the schedule simply runs on next launch for the current time.
  Future<void> _runDueRoutines(List<Routine> routines) async {
    final now = DateTime.now();
    final today = _todayKey(now);

    for (final routine in routines) {
      if (!routine.enabled || !_hasFiredToday(routine.id, today)) continue;
      if (_minutesOfDay(routine.timeOfDay) > now.hour * 60 + now.minute) {
        continue;
      }

      if (routine.lightsOnly) {
        widget.store.applyToLights(routine.turnOn);
      } else {
        widget.store.applyToAll(routine.turnOn);
      }
      _markFired(routine.id, today);
    }
  }

  bool _hasFiredToday(String id, String today) {
    final fired = (_firedStore[id] ?? '') == today;
    return !fired;
  }

  void _markFired(String id, String today) => _firedStore[id] = today;

  static final Map<String, String> _firedStore = {};

  String _todayKey(DateTime now) =>
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

  int _minutesOfDay(String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) return 0;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    return h * 60 + m;
  }

  Future<void> _addRoutine() async {
    final created = await showRoutineEditor(context);
    if (created == null) return;
    try {
      final routine = await insertRoutine(created);
      if (!mounted) return;
      setState(() => _routines = [...?_routines, routine]
        ..sort((a, b) => a.timeOfDay.compareTo(b.timeOfDay)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = 'Could not save the routine. Try again.');
    }
  }

  Future<void> _toggleEnabled(Routine routine, bool value) async {
    setState(() {
      _routines = [
        for (final r in _routines!)
          if (r.id == routine.id)
            Routine(
              id: r.id,
              name: r.name,
              timeOfDay: r.timeOfDay,
              turnOn: r.turnOn,
              lightsOnly: r.lightsOnly,
              enabled: value,
            )
          else
            r,
      ];
    });
    try {
      await updateEnabled(routine.id, value);
    } catch (_) {
      _load();
    }
  }

  Future<void> _confirmDelete(Routine routine) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete routine?'),
        content: Text('"${routine.name}" will be removed permanently.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _routines = [
        for (final r in _routines!) if (r.id != routine.id) r,
      ];
    });
    try {
      await deleteRoutine(routine.id);
    } catch (_) {
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final routines = _routines;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Automations',
              style: theme.textTheme.bodyMedium?.copyWith(color: kMutedInk),
            ),
            Text(
              'Routines',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: kInk,
        foregroundColor: Colors.white,
        onPressed: _addRoutine,
        icon: const Icon(Icons.add),
        label: const Text('New routine'),
      ),
      body: SafeArea(
        child: routines == null && _error == null
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? _ErrorView(message: _error!, onRetry: _load)
                : routines!.isEmpty
                    ? _EmptyView()
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 96),
                        children: [
                          for (final routine in routines)
                            _RoutineCard(
                              routine: routine,
                              onToggle: (v) => _toggleEnabled(routine, v),
                              onDelete: () => _confirmDelete(routine),
                            ),
                        ],
                      ),
      ),
    );
  }
}

class _RoutineCard extends StatelessWidget {
  final Routine routine;
  final ValueChanged<bool> onToggle;
  final VoidCallback onDelete;

  const _RoutineCard({
    required this.routine,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(
            routine.timeOfDay,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: routine.enabled ? Theme.of(context).colorScheme.onSurface : kMutedInk,
                ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  routine.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: routine.enabled
                            ? Theme.of(context).colorScheme.onSurface
                            : kMutedInk,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  routine.actionLabel,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kMutedInk),
                ),
              ],
            ),
          ),
          Switch(value: routine.enabled, onChanged: onToggle),
          IconButton(
            tooltip: 'Delete routine',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
            color: kMutedInk,
          ),
        ],
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.schedule_outlined, size: 40, color: kMutedInk),
            const SizedBox(height: 12),
            Text(
              'No routines yet',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Create one to switch devices automatically at a set time.',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: kMutedInk),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off_outlined, size: 40, color: kMutedInk),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}

Future<Routine?> showRoutineEditor(BuildContext context) {
  var name = '';
  TimeOfDay time = TimeOfDay.now();
  bool turnOn = false;
  bool lightsOnly = true;

  return showModalBottomSheet<Routine>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setSheetState) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            padding: EdgeInsets.fromLTRB(
              24, 12, 24,
              32 + MediaQuery.of(sheetContext).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'New routine',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Name, e.g. Nightly lights off',
                  ),
                  onChanged: (v) => name = v,
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.schedule_outlined),
                  title: Text(time.format(sheetContext)),
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: sheetContext,
                      initialTime: time,
                    );
                    if (picked != null) {
                      setSheetState(() => time = picked);
                    }
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Turn devices on'),
                  value: turnOn,
                  onChanged: (v) => setSheetState(() => turnOn = v),
                ),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Lights only')),
                    ButtonSegment(
                        value: false, label: Text('Everything')),
                  ],
                  selected: {lightsOnly},
                  onSelectionChanged: (s) =>
                      setSheetState(() => lightsOnly = s.first),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: kInk,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      final trimmed = name.trim();
                      if (trimmed.isEmpty) return;
                      Navigator.pop(
                        sheetContext,
                        Routine(
                          id: '',
                          name: trimmed,
                          timeOfDay:
                              '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                          turnOn: turnOn,
                          lightsOnly: lightsOnly,
                          enabled: true,
                        ),
                      );
                    },
                    child: const Text('Save routine'),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
