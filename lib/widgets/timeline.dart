import 'package:flutter/material.dart';

class TimelineWidget extends StatelessWidget {
  const TimelineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final times = ["6am", "7am", "8am", "9pm", "10am", "11am", "12pm"];
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.black12),
          bottom: BorderSide(color: Colors.black12),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: times.map((t) => Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  border: Border(right: BorderSide(color: Colors.black12)),
                ),
                alignment: Alignment.center,
                child: Text(t, style: const TextStyle(fontWeight: FontWeight.w500)),
              ),
            )).toList(),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1C1C28),
                    border: Border(right: BorderSide(color: Colors.black12)),
                  ),
                  alignment: Alignment.center,
                  child: const Text("06:43\nAM", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12, height: 1.1)),
                ),
              ),
              for (int i = 0; i < 6; i++)
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: const BoxDecoration(
                      border: Border(right: BorderSide(color: Colors.black12)),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
    );
  }
}
