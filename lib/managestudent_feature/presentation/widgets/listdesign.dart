import 'package:flutter/material.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/addmodelstd.dart';

class Listdesign extends StatelessWidget {
  const Listdesign({super.key, required this.addmodelstd});

  final Addmodelstd addmodelstd;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // Student Image
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  addmodelstd.imageUrl ?? "https://via.placeholder.com/60",
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Student Info
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    addmodelstd.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Semester: ${addmodelstd.semester}"),
                  Text("Session: ${addmodelstd.session}"),
                ],
              ),
            ),

            // Issued Books Count
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                addmodelstd.issuebooks.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
