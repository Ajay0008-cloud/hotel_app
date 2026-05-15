import '../Models/shifts_model.dart';
import '../Models/employees_model.dart';
import '../Models/shelf_life_model.dart';
import '../Models/order_model.dart';

final mockShifts = [
  Shift(title: "Guest Buffet - Breakfast", startTime: "6:00 AM - 8:00 AM", endTime: "8:30 AM - 11:00 AM"),
  Shift(title: "Event Buffet - Lunch", startTime: "10:00 AM - 12:00 PM", endTime: "12:30 PM - 2:00 PM"),
];

final mockEmployees = [
  Employee(name: "Rajeev Singh", role: "Head Chef"),
  Employee(name: "Anita Sharma", role: "Head Chef"),
  Employee(name: "Rajeev Singh", role: "Head Chef"),
  Employee(name: "Amit Kumar", role: "Head Chef"),
  Employee(name: "Priya Patel", role: "Sous Chef"),
  Employee(name: "Rajeev Singh", role: "Head Chef"),
  Employee(name: "Vikram Joshi", role: "Head Chef"),
  Employee(name: "Rajeev Singh", role: "Head Chef"),
];

final mockShelfLifeItems = [
  ShelfLifeItem(id: "IN01", name: "Tomato", type: "Vegetables", preservation: "Refrigerated"),
  ShelfLifeItem(id: "IN01", name: "Cheese", type: "Dairy", preservation: "Deep Freeze"),
  ShelfLifeItem(id: "IN01", name: "Rice", type: "Grocery", preservation: "Dry"),
  ShelfLifeItem(id: "IN01", name: "Tomato", type: "Vegetables", preservation: "Refrigerated"),
  ShelfLifeItem(id: "IN01", name: "Tomato", type: "Vegetables", preservation: "Refrigerated"),
  ShelfLifeItem(id: "IN01", name: "Tomato", type: "Vegetables", preservation: "Refrigerated"),
];

final mockOrders = [
  OrderModel(
    id: "10098",
    room: "A-101",
    status: "Prepairing",
    timer: "29:38",
    items: [
      OrderItem(name: "Butter Chicken", quantity: "2 x 500g", assigned: "Rahul K.", status: "Prepared"),
      OrderItem(name: "Butter Chicken", quantity: "2 x 500g", assigned: "Rahul K.", status: "Prepared"),
      OrderItem(name: "Butter Chicken", quantity: "2 x 500g", assigned: "Assign", status: "Prepared"),
    ],
  ),
  OrderModel(
    id: "10099",
    room: "B-202",
    status: "Prepairing",
    timer: "15:20",
    items: [
      OrderItem(name: "Paneer Tikka", quantity: "1 x 300g", assigned: "Amit S.", status: "Preparing"),
    ],
  ),
];
