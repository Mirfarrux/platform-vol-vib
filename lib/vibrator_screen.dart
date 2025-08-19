import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VibratorScreen extends StatelessWidget {
  static const platform = MethodChannel("vibrate_channel");
  const VibratorScreen({super.key});

  Future<void> _vibrate() async {
    try {
      await platform.invokeMethod("vibrate");
    } on PlatformException catch (e) {
      // ignore: avoid_print
      print("Vibration failed: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vibrate Test")),
      body: Center(
        child: ElevatedButton(
          onPressed: _vibrate,
          child: const Text("Vibrate 🚀"),
        ),
      ),
    );
  }
}
