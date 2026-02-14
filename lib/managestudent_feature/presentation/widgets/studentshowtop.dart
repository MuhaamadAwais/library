import 'package:flutter/material.dart';

class Studentshowtop extends StatelessWidget {
  const Studentshowtop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      height: height * 0.25,
      child: Container(
        width: width,
        height: height * 0.25,
        color: Colors.blue.shade400,
      ),
    );
  }
}
