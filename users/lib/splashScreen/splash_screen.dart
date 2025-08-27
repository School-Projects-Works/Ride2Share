import 'dart:async';

import 'package:flutter/material.dart';
import 'package:users/Assistants/assistant_methods.dart';
import 'package:users/global/global.dart';
import 'package:users/screens/login_screen.dart';
import 'package:users/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  startTimer() async {
    if(firebaseAuth.currentUser != null){
      await AssistantMethods.readCurrentOnlineUserInfo();
      await AssistantMethods.readOnlineDriverCarInfo();
      await AssistantMethods.readOnTripInformation();
      Timer(const Duration(seconds: 1), () {
        Navigator.push(context, MaterialPageRoute(builder: (c) => const MainScreen()));
      });
    }
    else{
      Timer(const Duration(seconds: 1), () {
        Navigator.push(context, MaterialPageRoute(builder: (c) => const LoginScreen()));
      });

    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Ride2Share',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
