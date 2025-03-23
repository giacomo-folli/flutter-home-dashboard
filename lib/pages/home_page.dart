import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inspo/util/smart_device_box.dart';
// import 'package:getwidget/getwidget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // padding consts
  final double horizontalPadding = 20;
  final double verticalPadding = 20;

  int onlineDevNum = 0;
  bool showWelcomeView = true;

  String avatarUrl =
      "https://images.unsplash.com/photo-1705069692809-43683f6e4baa?q=80&w=100&h=100&auto=format&fit=crop";

  // devices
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
      countOnlineDevices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // custom app bar
              Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //menu icon
                  children: [
                    Image.asset(
                      "lib/icons/menu.png",
                      height: 25,
                      color: Colors.grey[800],
                    ),

                    // account
                    ClipOval(child: Image.network(avatarUrl, scale: 3)),
                  ],
                ),
              ),

              // welcome home
              showWelcomeView
                  ? Card(
                    color: Colors.blue[200],
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8, left: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome Home",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.grey[700],
                                ),
                              ),
                              Text(
                                "Giacomo",
                                style: GoogleFonts.bebasNeue(fontSize: 72),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: Icon(Icons.close, size: 20),
                            onPressed: () {
                              setState(() {
                                showWelcomeView = false;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  )
                  : SizedBox(height: 0),

              // const SizedBox(height: 25),
              Divider(color: Colors.grey[400], thickness: 1),

              const SizedBox(height: 15),

              // devices grid
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: horizontalPadding,
                ),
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
