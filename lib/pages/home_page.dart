import 'package:flutter/material.dart';
import 'package:flutter_notie/flutter_notie.dart';
import 'package:inspo/components/menu_drawer.dart';
import 'package:inspo/components/smart_device_box.dart';
import 'package:inspo/components/welcome_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showWelcomeView = true;

  // account
  int onlineDevNum = 0;
  List mySmartDevices = [
    // [devName, iconPath, status]
    ["Light", "lib/icons/light-bulb.png", false],
    ["AC", "lib/icons/air-conditioner.png", false],
    ["TV", "lib/icons/smart-tv.png", false],
    ["Fan", "lib/icons/fan.png", false],
    ["Light 1", "lib/icons/light-bulb.png", false],
  ];
  void countOnlineDevices() {
    onlineDevNum = 0;
    for (var device in mySmartDevices) {
      if (device[2]) {
        onlineDevNum++;
      }
    }
  }

  void powerSwitchChanged(bool value, int idx) {
    setState(() {
      mySmartDevices[idx][2] = value;
      FlutterNotie.success(
        context,
        message:
            '${mySmartDevices[idx][0]} ${mySmartDevices[idx][2] ? "enabled" : "disabled"}!',
        duration: const Duration(milliseconds: 500),
      );
      countOnlineDevices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // welcome home
              WelcomeCard(showCard: showWelcomeView),

              const SizedBox(height: 5),

              Row(
                spacing: 5.0,
                children: [
                  FilledButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        Colors.blue.shade900,
                      ),
                      shadowColor: WidgetStateProperty.all(Colors.black),
                      elevation: WidgetStateProperty.all(2.0),
                    ),
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        builder: (BuildContext context) {
                          return MenuDrawer();
                        },
                      );
                    },
                    child: Text("Menu"),
                  ),

                  FilledButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        Colors.blue.shade900,
                      ),
                      shadowColor: WidgetStateProperty.all(Colors.black),
                      elevation: WidgetStateProperty.all(2.0),
                    ),
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        builder: (BuildContext context) {
                          return MenuDrawer();
                        },
                      );
                    },
                    child: Icon(Icons.info_outline),
                  ),
                ],
              ),

              // const SizedBox(height: 25),
              Divider(color: Colors.grey[400], thickness: 1),

              // spacer
              const SizedBox(height: 15),

              Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      "Devices",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        backgroundColor: Colors.transparent,
                        fontSize: 22,
                        color: Colors.grey[800],
                      ),
                    ),
                    Text(
                      "$onlineDevNum online",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 15,
                        backgroundColor: Colors.transparent,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: GridView.builder(
                  itemCount: mySmartDevices.length,
                  physics: ClampingScrollPhysics(),
                  // physics: const NeverScrollableScrollPhysics(),
                  // padding: const EdgeInsets.all(12.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),

                  itemBuilder: (context, index) {
                    return SmartDeviceBox(
                      name: mySmartDevices[index][0],
                      iconPath: mySmartDevices[index][1],
                      status: mySmartDevices[index][2],
                      onChanged: (value) => powerSwitchChanged(value, index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
