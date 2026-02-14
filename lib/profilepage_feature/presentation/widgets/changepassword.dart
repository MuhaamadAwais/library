import 'dart:math';

import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';

class Changepassword extends StatelessWidget {
  const Changepassword({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        showBottomSheet(
          context: context,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          builder: (context) {
            return SizedBox(
              height: height * 0.45,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    SizedBox(
                      width: width * 0.4,
                      child: Divider(thickness: 4, color: Appcolors.accent),
                    ),
                    Text(
                      "Change Password",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        hint: Text("new Password"),
                      ),
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        hint: Text("Confirm Password"),
                      ),
                    ),
                    Container(
                      height: height * 0.06,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Appcolors.primary,
                      ),
                      child: Center(
                        child: Text(
                          'Save',
                          style: TextStyle(
                            color: Appcolors.background,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Column(
        children: [
          Divider(thickness: 3, color: Colors.black),
          Row(
            children: [
              Expanded(flex: 3, child: Icon(Icons.lock_outline)),
              Expanded(
                flex: 5,
                child: Text(
                  "Change Password",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Transform.rotate(
                  angle: pi * -3,
                  child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
