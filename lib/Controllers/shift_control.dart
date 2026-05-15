import '../Models/shifts_model.dart';
import '../data/mock_data.dart';

class ShiftController {
  // Get all shifts
  List<Shift> getShifts() {
    return mockShifts;
  }

  // Add a new shift
  void addShift(String title, String start, String end) {
    mockShifts.add(Shift(title: title, startTime: start, endTime: end));
  }
}
