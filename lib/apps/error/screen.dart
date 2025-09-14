import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/values/colors.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: CL_SILVER_LIGHT,
            centerTitle: true,
            elevation: 0,
            leading: InkWell(
                child: Center(
                    child: SvgPicture.asset(
                        'assets/images/ic-chevron-back.svg',
                        fit: BoxFit.fill,
                        height: 26.0)),
                onTap: () => Navigator.pop(context)),
            title: Text('Error',
                style: TextStyle(fontWeight: FontWeight.w600))),
        body: SingleChildScrollView(
            child: Padding(
                child: Text('Not found.',
                    style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        height: 1.7,
                        letterSpacing: 0.5),
                    textAlign: TextAlign.justify),
                padding: const EdgeInsets.all(20.0))));
  }
}
