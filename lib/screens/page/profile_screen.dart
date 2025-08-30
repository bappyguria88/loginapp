import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loginapp/screens/login_screen.dart';
import 'package:loginapp/screens/page/location_screen.dart';
import 'package:loginapp/screens/profile_image_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController newPasswordTEController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var box = Hive.box('loginBox');
  var profileImage = Hive.box('profileImage');

  String? userName;
  String? password;


  final ImagePicker imagePicker = ImagePicker();

  Future<void> _pickImage() async {
     XFile? picked = await imagePicker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        String path = picked.path;
      profileImage.put('imges', path);
      });
    }
  }

  void _loadUserData() {
    var box = Hive.box('loginBox');
    userName = box.get('username');
    password = box.get('password');
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    var box = Hive.box('loginBox');
    String? path = profileImage.get('imges');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (contex) => const LocationScreen()));
              },
              icon: const Icon(Icons.location_city)),
          IconButton(
              onPressed: () {
                setState(() {
                  box.clear();
                });
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (contex) => const LoginScreen()));
              },
              icon: const Icon(Icons.logout)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              GestureDetector(
                onDoubleTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>const ProfileImageScreen()));
                },
                  onTap: _pickImage,
                  child: ClipOval(
                    child: SizedBox.fromSize(
                      size:const Size.fromRadius(38), // Image radius
                      child: path == null ? Image.network('https://cdn-icons-png.flaticon.com/512/149/149071.png',fit: BoxFit.cover,) : Image.file(File(path),fit: BoxFit.cover,),
                    ),
                  )),
              const SizedBox(
                height: 20,
              ),
              TextFormField(
                enabled: false,
                decoration: InputDecoration(hintText: userName),
              ),
              const SizedBox(
                height: 8,
              ),
              TextFormField(
                enabled: false,
                decoration: InputDecoration(hintText: box.get('password')),
              ),
              const SizedBox(
                height: 8,
              ),
              TextFormField(
                  controller: newPasswordTEController,
                  decoration: const InputDecoration(hintText: 'New Password'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }
                    return null;
                  }),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        box.put('password', newPasswordTEController.text);
                        newPasswordTEController.clear();
                      });
                    }
                  },
                  child: const Text('Change Password'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
