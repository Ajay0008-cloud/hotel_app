class OrderItem {
  final String name;
  final String quantity;
  final String assigned;
  final String status;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.assigned,
    required this.status,
  });
}

class OrderModel {
  final String id;
  final String room;
  final String status;
  final String timer;
  final List<OrderItem> items;

  OrderModel({
    required this.id,
    required this.room,
    required this.status,
    required this.timer,
    required this.items,
  });
}
