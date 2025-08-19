import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VolumeScreen extends StatefulWidget {
  const VolumeScreen({super.key});

  @override
  State<VolumeScreen> createState() => _VolumeScreenState();
}

class _VolumeScreenState extends State<VolumeScreen> {
  static const platform = MethodChannel("com.example.volume/channel");
  String _volumeText = "Hali o'qilmadi";

  Future<void> _getVolume() async {
    try {
      final int volume = await platform.invokeMethod("getVolume");
      setState(() {
        _volumeText = "Hozirgi ovoz balandligi: $volume";
      });
    } on PlatformException catch (e) {
      setState(() {
        _volumeText = "Xatolik: ${e.message}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ovoz balandligi")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_volumeText, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getVolume,
              child: const Text("Ovoz balandligini olish"),
            ),
          ],
        ),
      ),
    );
  }
}
