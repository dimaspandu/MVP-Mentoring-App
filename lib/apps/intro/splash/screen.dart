import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mvp_mentoring_app/src/res/values/colors.dart';

class SplashScreen extends StatefulWidget {
  final breakpoints;

  SplashScreen(this.breakpoints);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, widget.breakpoints);
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle.dark.copyWith(statusBarColor: CL_BLACK));

    return Scaffold(
        backgroundColor: CL_DARK_BLUE,
        body: Center(
            child: Text('Mentoring',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'MajorMonoDisplay',
                    fontSize: 40.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.03))));
  }
}
