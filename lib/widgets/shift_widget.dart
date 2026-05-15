import 'package:flutter/material.dart';
import '../Models/shifts_model.dart';

class ShiftWidget extends StatelessWidget {
  final Shift shift;
  const ShiftWidget({super.key, required this.shift});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(8), // approx 0.03 opacity
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(shift.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
              const Icon(Icons.more_horiz, color: Colors.black26),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildInfoChip(Icons.access_time, "Prep: ${shift.startTime}"),
              _buildInfoChip(Icons.restaurant, "Serve: ${shift.endTime}"),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Text("Menu", style: TextStyle(color: Color(0xFF0F9D58), fontWeight: FontWeight.w600, fontSize: 13, decoration: TextDecoration.underline)),
              SizedBox(width: 16),
              Text("Live Counter", style: TextStyle(color: Color(0xFF0F9D58), fontWeight: FontWeight.w600, fontSize: 13, decoration: TextDecoration.underline)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.black45),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 13, color: Colors.black54)),
      ],
    );
  }
}
