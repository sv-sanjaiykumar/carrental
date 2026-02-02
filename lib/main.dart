import 'package:carrental/presentation/pages/car_details_page.dart';
import 'package:carrental/presentation/pages/map_page.dart';
import 'package:carrental/presentation/pages/onboarding_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔑 REQUIRED: Set Mapbox access token for Flutter
  MapboxOptions.setAccessToken(
    "pk.eyJ1Ijoic2FuamFpeSIsImEiOiJjbWw1ZHEydHYwMGdjM2ZxeG9rb3d4c3NiIn0.23gvX_wZRtRkJSMH-30iYw",
  );

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MapPage(), // ✅ start here
    );
  }
}
