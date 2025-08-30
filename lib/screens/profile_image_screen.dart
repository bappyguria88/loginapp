import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfileImageScreen extends StatefulWidget {
  const ProfileImageScreen({super.key});

  @override
  State<ProfileImageScreen> createState() => _ProfileImageScreenState();
}

class _ProfileImageScreenState extends State<ProfileImageScreen> {
  @override
  Widget build(BuildContext context) {
    var profileImage = Hive.box('ProfileImage');
    String? image = profileImage.get('imges');
    return  Scaffold(
      body: Center(child: Image.file(File(image!))),
    );
  }
}