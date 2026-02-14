import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';

class Topissue extends StatelessWidget {
  const Topissue({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.25,
      width: width,
      color: Appcolors.secondary,
    );
  }
}
