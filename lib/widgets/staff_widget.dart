import 'package:flutter/material.dart';
import '../Models/employees_model.dart';

class StaffWidget extends StatelessWidget {
  final Employee employee;
  
  const StaffWidget({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    // Alternating color logic based on some string length or hash for now
    bool isGreen = employee.name.length % 2 == 0;
    Color bgColor = isGreen ? const Color(0xFFD9F3E6) : const Color(0xFFFFF6D9);
    Color textColor = isGreen ? const Color(0xFF0F9D58) : const Color(0xFFD4AF37); // matching green/yellow text

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Row(
        children: [
          // Simulate some offset like a Gantt chart based on name length just for visual variance
          SizedBox(width: (employee.name.length % 4) * 20.0),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Text(
                    "3:45/8hour",
                    style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    "${employee.name} | ${employee.role}",
                    style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          // Add some space on the right so it doesn't span the whole width always
          SizedBox(width: ((employee.name.length + 2) % 4) * 20.0),
        ],
      ),
    );
  }
}
