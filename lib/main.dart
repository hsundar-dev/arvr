import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  static const platform = MethodChannel("arvr/vr");

  void _launchVrActivity() async {
    try {
      await platform.invokeMethod("openVr");
    } on PlatformException catch (e) {
      print("Failed to launch VR Activity: '${e.message}'.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Flutter VR")),
        body: Center(
          child: ElevatedButton(
            onPressed: _launchVrActivity,
            child: Text("Launch VR"),
          ),
        ),
      ),
    );
  }
}