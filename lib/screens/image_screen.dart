import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  @override
  Widget build(BuildContext context) {
    var profileImage = Hive.box('profileImage');
    String images = profileImage.get('imges');
    return Scaffold(
      body: Center(child: Image.file(File(images))),
    );
  }
}