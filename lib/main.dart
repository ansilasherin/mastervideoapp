import 'package:flutter/material.dart';
import 'package:novvindusashfackproject/provider/authprovider.dart';
import 'package:novvindusashfackproject/view/loginscreen.dart';
import 'package:novvindusashfackproject/provider/catproo.dart';
import 'package:novvindusashfackproject/provider/feedprovider.dart';
import 'package:novvindusashfackproject/provider/feeduploadprovider.dart';
import 'package:novvindusashfackproject/view/homescreen.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FeedProvider()),
          ChangeNotifierProvider(create: (_) => CatProvider()),
          ChangeNotifierProvider(create: (_) => FeedUploadProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
   Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OTP Login Demo',
      home: LoginScreen(),
    );
  }
}
