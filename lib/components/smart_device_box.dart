import 'package:flutter/material.dart';
import 'package:inspo/theme.dart';

class SmartDeviceBox extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool isOn;
  final ValueChanged<bool> onChanged;

  const SmartDeviceBox({
    super.key,
    required this.name,
    required this.icon,
    required this.isOn,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.onSurface;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isOn ? ink : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                icon,
                size: 22,
                color: isOn ? Colors.white : ink,
              ),
              Switch(
                value: isOn,
                onChanged: onChanged,
                activeThumbColor: ink,
                activeTrackColor: Colors.white70,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.grey.shade400,
              ),
            ],
          ),
          const Spacer(),
          Text(
            name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isOn ? Colors.white : ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            isOn ? 'On' : 'Off',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isOn ? Colors.white70 : kMutedInk,
            ),
          ),
        ],
      ),
    );
  }
}
