import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';

class DeviceInfoScreen extends StatefulWidget {
  const DeviceInfoScreen({super.key});

  @override
  State<DeviceInfoScreen> createState() => _DeviceInfoScreenState();
}

class _DeviceInfoScreenState extends State<DeviceInfoScreen> {
  String deviceInfo = 'Fetching device info...';

  Future<void> getDeviceInfo() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    String info = '';

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        info =
            'Android ${androidInfo.version.release} (SDK ${androidInfo.version.sdkInt})\n'
            'Manufacturer: ${androidInfo.manufacturer}\n'
            'Model: ${androidInfo.model}';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        info =
            'iOS ${iosInfo.systemName} ${iosInfo.systemVersion}\n'
            'Model: ${iosInfo.utsname.machine}\n'
            'Device: ${iosInfo.name}';
      } else {
        info = "Unsupported platform";
      }
    } catch (e) {
      info = "Failed to get device info: $e";
    }

    if (mounted) {
      setState(() {
        deviceInfo = info;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getDeviceInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Device Info')),
      body: Center(child: Text(deviceInfo, style: const TextStyle(fontSize: 16))),
    );
  }
}
