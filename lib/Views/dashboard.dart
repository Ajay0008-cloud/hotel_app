import 'package:flutter/material.dart';
import '../widgets/custombar_widget.dart';
import 'schedule.dart';
import 'employee.dart';
import 'shift.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const Text("Kitchen Operations", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              const SizedBox(width: 16),
              Icon(Icons.calendar_today, size: 16, color: Colors.black54),
              const SizedBox(width: 6),
              Text(
                "${DateTime.now().day.toString().padLeft(2, '0')}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().year}",
                style: const TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          centerTitle: false,
          bottom: const CustomBarWidget(),
        ),
        body: const TabBarView(
          children: [
            SchedulePage(),
            EmployeePage(),
            ShiftPage(),
            Center(child: Text("Production Page")),
          ],
        ),
      ),
    );
  }
}
