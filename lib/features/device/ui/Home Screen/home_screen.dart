import 'package:flutter/material.dart';
import 'package:q_vault/features/device/ui/tabs/encrypt.dart';
import 'package:q_vault/features/device/ui/tabs/fake_mode.dart';
import 'package:q_vault/features/device/ui/tabs/hardware_key.dart';
import 'package:q_vault/features/device/ui/tabs/kill_switch.dart';
import 'package:q_vault/features/device/ui/tabs/recovery.dart';
import 'package:q_vault/features/device/ui/tabs/status.dart';
import 'package:q_vault/features/device/widgets/card_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "home";

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          "Q-Vault",
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: GridView.count(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        padding: EdgeInsets.all(20),
        children: [
          CardWidget(
            title: 'Encrypt',
            icon: Icons.security,
            iconColor: Colors.indigo,
            backgroundColor: Colors.indigo.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, Encrypt.routeName);
            },
          ),
          CardWidget(
            title: 'Hardware Key',
            icon: Icons.developer_board,
            iconColor: Colors.deepOrange,
            backgroundColor: Colors.orange.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, HardwareKey.routeName);
            },
          ),
          CardWidget(
            title: 'Status',
            icon: Icons.info_outline,
            iconColor: Colors.green,
            backgroundColor: Colors.blueGrey.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, Status.routeName);
            },
          ),
          CardWidget(
            title: 'Kill Switch',
            icon: Icons.warning_amber_rounded,
            iconColor: Colors.redAccent,
            backgroundColor: Colors.red.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, KillSwitch.routeName);
            },
          ),
          CardWidget(
            title: 'Fake Mode',
            icon: Icons.theater_comedy,
            iconColor: Colors.deepPurpleAccent,
            backgroundColor: Colors.purple.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, FakeMode.routeName);
            },
          ),
          CardWidget(
            title: 'Recovery',
            icon: Icons.backup,
            iconColor: Colors.green,
            backgroundColor: Colors.green.withOpacity(0.12),
            onTap: () {
              Navigator.pushReplacementNamed(context, Recovery.routeName);
            },
          ),
        ],
      ),
    );
  }
}

