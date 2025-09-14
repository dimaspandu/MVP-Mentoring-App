import 'package:flutter/material.dart';

class BreakRow extends StatelessWidget {
  final double height;

  const BreakRow(this.height, {super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(color: Colors.transparent, height: height);
  }
}

