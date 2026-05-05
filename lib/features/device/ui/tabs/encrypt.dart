import 'package:flutter/material.dart';

class Encrypt extends StatelessWidget {
  static const routeName = "Encrypt";

  const Encrypt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text(
          "Encrypt",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),


    );
  }
}