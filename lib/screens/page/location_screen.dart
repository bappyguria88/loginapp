import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocatiionScreenState();
}

class _LocatiionScreenState extends State<LocationScreen> {

  bool inProgress = false;

  String country ='';
  String city = '';
  String street = '';
  String postalCode = '';

  Future<void> getCurrentLocation()async{
   setState(() {
      inProgress = true;
   });
    bool saveServiceEnable;
    LocationPermission permission;

    saveServiceEnable = await Geolocator.isLocationServiceEnabled();
    if(!saveServiceEnable){
      return Future.error('Location services are disabled.');
    }
    permission =await Geolocator.checkPermission();
    if(permission == LocationPermission.denied){
      permission =await Geolocator.requestPermission();
      if(permission == LocationPermission.denied){
        return Future.error('Location permissions are denied');
      }
    }

    if(permission == LocationPermission.deniedForever){
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);

    Placemark place = placemarks[0]; 

    setState(() {
    country = place.country.toString() ;
    city = place.locality.toString();
    street = place.street.toString();
    postalCode = place.postalCode.toString();
    });
    
    print("Country: ${place.country}");
    print("City: ${place.locality}");
    print("Street: ${place.street}");
    print("Postal Code: ${place.postalCode}");

    setState(() {
       inProgress = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Location'),),
      body:Center(
      
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            inProgress ?const Center(child: const CircularProgressIndicator()) :  Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
              
                children: [
                  Text('Country :$country',style: TextStyle(fontSize: 18),),
                  Text('City :$city',style: TextStyle(fontSize: 18),),
                  Text('Street :$street',style: TextStyle(fontSize: 18),),
                  Text('Postal Code :$postalCode',style: TextStyle(fontSize: 18),),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Center(
              child: ElevatedButton(onPressed: (){
                getCurrentLocation();
              }, child: Text('Get Location')),
            )
          ],
        ),
      ),
    );
  }
}