import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';

class AlertWid extends StatelessWidget {
  const AlertWid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Appcolors.accent,
        boxShadow: [
          BoxShadow(
            color: Appcolors.secondary,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // ⚠️ Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Appcolors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.black87,
              size: 26,
            ),
          ),

          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Text(
              "\ 5 days dueCount books due today",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D2D2D),
              ),
            ),
          ),

          // Arrow
          const Icon(
            Icons.chevron_right_rounded,
            color: Colors.black45,
            size: 28,
          ),
        ],
      ),
    );
  }
}
