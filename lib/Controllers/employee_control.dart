import '../Models/employees_model.dart';
import '../data/mock_data.dart';

class EmployeeController {
  // Get all employees
  List<Employee> getEmployees() {
    return mockEmployees;
  }

  // Add a new employee
  void addEmployee(String name, String role) {
    mockEmployees.add(Employee(name: name, role: role));
  }
}
