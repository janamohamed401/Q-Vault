import 'package:flutter/material.dart';
import 'package:q_vault/core/security/security_service.dart';

class Status extends StatelessWidget {
  static const routeName = "Status";

  const Status({super.key});

  @override
  Widget build(BuildContext context) {
    final security = SecurityService.instance;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Status"),
        backgroundColor: Colors.black,
      ),

      body: Center(
        child: ValueListenableBuilder(
          valueListenable: security.stateNotifier,
          builder: (context, value, child) {
            return Text(
              security.getStatus(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
      ),
    );
  }
}