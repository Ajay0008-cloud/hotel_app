import 'package:flutter/material.dart';
import '../widgets/timeline.dart';
import '../widgets/buffet_widget.dart';
import '../widgets/staff_widget.dart';
import '../Controllers/employee_control.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeController = EmployeeController();
    final employees = employeeController.getEmployees();

    return Column(
      children: [
        const TimelineWidget(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              IntrinsicHeight(
                child: BuffetWidget(
                  title: "Guest Buffet - Breakfast",
                  prepTime: "6:00 AM - 8:00 AM",
                  serveTime: "8:30 AM - 11:00 AM",
                  links: const ["Menu", "Live Counter"],
                ),
              ),
              IntrinsicHeight(
                child: BuffetWidget(
                  title: "Event Buffet - Lunch",
                  prepTime: "10:00 AM - 12:00 PM",
                  serveTime: "12:30 PM - 2:00 PM",
                  links: const ["Menu"],
                ),
              ),
              const SizedBox(height: 8),
              ...employees.map((e) => StaffWidget(employee: e)),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }
}
