import 'package:flutter/material.dart';
import 'package:inspo/components/smart_device_box.dart';
import 'package:inspo/data/device_store.dart';
import 'package:inspo/pages/settings_sheet.dart';
import 'package:inspo/theme.dart';

class DashboardPage extends StatelessWidget {
  final DeviceStore store;

  const DashboardPage({super.key, required this.store});

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  Future<void> _openSettings(BuildContext context) async {
    final updated = await showSettingsSheet(context, store.devices);
    if (updated != null) {
      store.setAll(updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final devices = store.devices;
        final active = store.activeCount;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            toolbarHeight: 72,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _greeting,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: kMutedInk,
                  ),
                ),
                Text(
                  'Your home',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Settings',
                onPressed: () => _openSettings(context),
                icon: const Icon(Icons.settings_outlined),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                  child: _StatusStrip(
                    active: active,
                    total: devices.length,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                  child: Text(
                    'All devices',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.15,
                    ),
                    itemCount: devices.length,
                    itemBuilder: (context, index) {
                      final device = devices[index];
                      return SmartDeviceBox(
                        name: device.name,
                        icon: device.icon,
                        isOn: device.isOn,
                        onChanged: (value) => store.toggle(device.name, value),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatusStrip extends StatelessWidget {
  final int active;
  final int total;

  const _StatusStrip({required this.active, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$active of $total on',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  active == 0
                      ? 'Everything is off right now'
                      : 'Running smoothly',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kMutedInk,
                      ),
                ),
              ],
            ),
          ),
          Icon(
            active == 0 ? Icons.nightlight_round : Icons.wb_sunny_outlined,
            size: 28,
            color: kMutedInk,
          ),
        ],
      ),
    );
  }
}
