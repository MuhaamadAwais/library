import 'package:flutter/material.dart';

class BackmanagestdWid extends StatelessWidget {
  const BackmanagestdWid({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      height: height,
      child: Container(width: width, height: height, color: Colors.black38),
    );
  }
}
