import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:platform_space_vib_vol/vibrator_screen.dart';
import 'package:platform_space_vib_vol/volume_scree.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int selectectedIndex = 0;

  List<Widget> screens = [VibratorScreen(), VolumeScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black38, spreadRadius: 0, blurRadius: 10),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.0),
            topRight: Radius.circular(30.0),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.shifting,
            onTap: (value) {
              log(value.toString());
              setState(() {
                selectectedIndex = value;
              });
            },
            selectedItemColor: Colors.black,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            currentIndex: selectectedIndex,
            items: [
              BottomNavigationBarItem(
                label: "Volume",
                icon: Icon(Icons.volume_down),
              ),
              BottomNavigationBarItem(
                label: "vibration",
                icon: Icon(Icons.vibration),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
