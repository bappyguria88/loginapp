import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:loginapp/model/productItem.dart';
import 'package:loginapp/screens/splash_screen.dart';
import 'model/image_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ProductItemAdapter());
  Hive.openBox<ProductItem>('cartList');
  Hive.registerAdapter(ImageModelAdapter());
  await Hive.openBox<ImageModel>('images');
  await Hive.openBox('loginBox');
  Hive.openBox('userData');
  await Hive.openBox('profileImage');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            fillColor: Colors.grey.shade200,
            filled: true,
            border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(5)),
          )),
      home: const SplashScreen(),
    );
  }
}
