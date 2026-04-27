import 'package:flutter/material.dart';
import 'package:flutter_01/screen/create_account.dart';
import 'package:flutter_01/screen/forgot_password.dart';
import 'package:flutter_01/screen/home_screen.dart';
import 'package:flutter_01/screen/login_screen.dart';
import 'package:flutter_01/screen/marketplace_screen.dart';
import 'package:flutter_01/screen/reset_password.dart';
import 'package:flutter_01/screen/profile_settings_screen.dart';
import 'package:flutter_01/screen/chat_screen.dart';
import 'package:flutter_01/screen/root_screen.dart';
import 'package:hive/hive.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.openBox("myBox");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:!true,
      title: 'Flutter Demo',
      // theme: ThemeData(
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
      // ),
      home: LoginScreen(),
    );
  }
}
