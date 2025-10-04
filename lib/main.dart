import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'screens/Landing_page.dart';
import 'screens/door_event.dart';
import 'dart:async';
import 'dart:io' show Directory;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize path provider first
    final documentDir = await getApplicationDocumentsDirectory();
    Hive.init(documentDir.path);
    Hive.registerAdapter(DoorEventAdapter());
    await Hive.openBox<DoorEvent>('door_events');
  } catch (e) {
    // If Hive initialization fails, continue without it
    print('Hive initialization failed: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Door Lock',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:
          LandingPage(), // Removed const since LandingPage is not a const constructor
      debugShowCheckedModeBanner: false,
    );
  }
}
