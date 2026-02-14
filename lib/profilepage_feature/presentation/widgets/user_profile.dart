import 'dart:math';

import 'package:flutter/material.dart';
import 'package:librarystore/profilepage_feature/presentation/pages/addprofile.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(thickness: 3, color: Colors.black),
        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => Addprofile()));
          },
          child: Row(
            children: [
              Expanded(flex: 3, child: Icon(Icons.account_balance)),
              Expanded(
                flex: 5,
                child: Text(
                  "User Profile",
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
        ),
      ],
    );
  }
}
