import 'package:flutter/material.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/studentbookslist.dart';

class Islamiyatbook extends StatelessWidget {
  const Islamiyatbook({super.key});

  @override
  Widget build(BuildContext context) {
     return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Islamiyat Books",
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