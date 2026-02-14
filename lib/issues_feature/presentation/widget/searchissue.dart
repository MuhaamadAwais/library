import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';

class Searchissue extends StatelessWidget {
  const Searchissue({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: width,
        height: height * 0.06,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Appcolors.background,
        ),
        child: TextField(
          decoration: InputDecoration(
            border:InputBorder.none ,
            prefixIcon: Icon(Icons.search),
            hint: Text("Search by title or author"),
          ),
        ),
      ),
    );
  }
}
