import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_page.dart' show HomePage, LoginScreen;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const VillagersApp());
}

class VillagersApp extends StatelessWidget {
  const VillagersApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Village Connect',
      theme: ThemeData(primarySwatch: Colors.green),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
