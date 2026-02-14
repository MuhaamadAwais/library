import 'package:flutter/material.dart';
import 'package:librarystore/profilepage_feature/presentation/widgets/changepassword.dart';
import 'package:librarystore/profilepage_feature/presentation/widgets/profileimages_wid.dart';
import 'package:librarystore/profilepage_feature/presentation/widgets/text_wid.dart';
import 'package:librarystore/profilepage_feature/presentation/widgets/user_profile.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                TextWid(),
                SizedBox(height: 20),
                ProfileimagesWid(),
                SizedBox(height: 20),
                UserProfile(),
                SizedBox(height: 20),
                Changepassword(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
