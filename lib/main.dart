import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sep/firebase_options.dart';
import 'package:flutter_sep/screens/dashboard.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_sep/widgets/main_navigation.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Request location permission before starting the app
  await requestLocationPermission();

  runApp(const MyApp());
}

Future<void> requestLocationPermission() async{
  //check the current permission status
  var status = await Permission.location.request();

  if (status.isGranted){
    print("Location permission granted"); // dont use print in production code
  } else if (status.isDenied) {
    print("Location permission denied");
  } else if (status.isPermanentlyDenied) {
    print("Location permission permanently denied. Open settings to enable");
    await openAppSettings();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      //home: const Dashboard(),
      home: const MainNavigation(),
    );
  }
}
