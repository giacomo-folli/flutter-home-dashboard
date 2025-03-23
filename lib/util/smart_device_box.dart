import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SmartDeviceBox extends StatelessWidget {
  final String name;
  final String iconPath;
  final bool status;
  void Function(bool)? onChanged;

  SmartDeviceBox({
    super.key,
    required this.name,
    required this.iconPath,
    required this.status,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: status ? Colors.grey[200] : Colors.grey[600],
      elevation: 3,
      shadowColor: Colors.grey[100],
      child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //name + icon
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // icon
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      color: status ? Colors.black : Colors.white,
                    ),
                  ),

                  Image.asset(
                    iconPath,
                    height: 22,
                    color: status ? Colors.black : Colors.white,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 8, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CupertinoSwitch(
                    value: status,
                    onChanged: onChanged,
                    inactiveTrackColor: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
