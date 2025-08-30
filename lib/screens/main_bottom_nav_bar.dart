import 'package:flutter/material.dart';
import 'package:loginapp/screens/image_screen.dart';
import 'package:loginapp/screens/page/device_info.dart';
import 'package:loginapp/screens/page/gallery_screen.dart';
import 'package:loginapp/screens/page/home_screen.dart';

import 'package:loginapp/screens/page/profile_screen.dart';

class MainBottomNavBar extends StatefulWidget {
  const MainBottomNavBar({super.key});

  @override
  State<MainBottomNavBar> createState() => _MainBottomNavBarState();
}

class _MainBottomNavBarState extends State<MainBottomNavBar> {
  int _selectedInex = 0;

  void changeIndex (int index){
    
    setState(() {
      _selectedInex = index;
    });
  }


  @override
  Widget build(BuildContext context) {

    List<Widget> pajes = [
      const HomeScreen(),
      const DeviceInfoScreen(),
      const GalleryScreen(),
      const ProfileScreen()
    ];

    return Scaffold(
          body: pajes[_selectedInex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedInex,
            onTap: changeIndex,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home),
                label: 'Home',
                backgroundColor: Theme.of(context).primaryColor,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.mobile_friendly),
                label: 'Device',
                backgroundColor: Theme.of(context).primaryColor,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.browse_gallery),
                label: 'Gallery',
                backgroundColor: Theme.of(context).primaryColor,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person),
                label: 'Profile',
                backgroundColor: Theme.of(context).primaryColor,
              ),
            ],
          ),
        );
  }
}
