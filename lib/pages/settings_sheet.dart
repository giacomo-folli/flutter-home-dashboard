import 'package:flutter/material.dart';
import 'package:inspo/data/devices.dart';
import 'package:inspo/theme.dart';

Future<List<SmartDevice>?> showSettingsSheet(
  BuildContext context,
  List<SmartDevice> devices,
) {
  return showModalBottomSheet<List<SmartDevice>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      var draft = List.of(devices);
      final options = [...defaultDevices, ...devices].fold<List<SmartDevice>>(
        [],
        (acc, d) => acc.any((a) => a.name == d.name) ? acc : [...acc, d],
      );

      return StatefulBuilder(
        builder: (context, setSheetState) {
          bool added(SmartDevice d) => draft.any((x) => x.name == d.name);

          void toggleAvailable(SmartDevice d) {
            setSheetState(() {
              draft = added(d)
                  ? draft.where((x) => x.name != d.name).toList()
                  : [...draft, d.copyWith(isOn: false)];
            });
          }

          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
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
                  'Home settings',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  'Choose which devices appear on your dashboard.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kMutedInk),
                ),
                const SizedBox(height: 16),
                ...options.map(
                  (d) => CheckboxListTile(
                    value: added(d),
                    onChanged: (_) => toggleAvailable(d),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(d.name),
                    secondary: Icon(d.icon, color: kMutedInk),
                  ),
                ),
                const SizedBox(height: 8),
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
                    onPressed: () => Navigator.pop(sheetContext, draft),
                    child: const Text('Done'),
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
