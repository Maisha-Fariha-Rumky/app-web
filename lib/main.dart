import 'dart:io';

import 'package:app_web/views/main_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb || Platform.isAndroid
        ? FirebaseOptions(
            apiKey: "AIzaSyBDcRMR7iuPSol7JvlxR7ygvv-lcMduVvY",
            appId: "1:949518316592:web:c3f56f908487bc8fe2a9f5",
            messagingSenderId: "949518316592",
            projectId: "ecommercestoreapp-f1fd5",
          )
        : null,
  );
  WidgetsFlutterBinding.ensureInitialized();
//supabase setup
  await Supabase.initialize(
      url: 'https://ewhrgprlefhqcreromjm.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV3aHJncHJsZWZocWNyZXJvbWptIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTI4MjI5NDMsImV4cCI6MjA2ODM5ODk0M30.IfCmqt6DVLw1u1hmp-He3EhPHs0J9y2DzUef0a0bGtE',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainScreen(),
      builder: EasyLoading.init(),
    );
  }
}
