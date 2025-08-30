import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:loginapp/screens/login_screen.dart';
import 'package:loginapp/screens/main_bottom_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var loginBox = Hive.box('loginBox');
 
  void goNext() async {
    await Future.delayed(const Duration(seconds: 2)); // Splash delay

    String? username = loginBox.get('username');

    if (username != null) {
      // আগে login করা আছে → HomeScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainBottomNavBar()),
      );
    } else {
   
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    // Timer(
    //   Duration(seconds: 3),
    //   () => Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (context) =>const LoginScreen(),
    //     ),
    //   ),
    // );

    goNext();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('WELCOME',style: TextStyle(fontSize: 20),),
            SizedBox(height: 20,),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
