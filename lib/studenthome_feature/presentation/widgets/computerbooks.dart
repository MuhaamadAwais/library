import 'package:flutter/material.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/studentbookslist.dart' show Studentbookslist, studentbooksmodel;

class Computerbooks extends StatelessWidget {
  const Computerbooks({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Computer Books",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
      
          Studentbookslist(studentbooksmodel: studentbooksmodel),
        ],
      ),
    );
  }
}