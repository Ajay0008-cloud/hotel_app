import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class ShiftPage extends StatelessWidget {
  const ShiftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Table header
        Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Row(
            children: const [
              Expanded(flex: 2, child: Text("Item ID", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black45))),
              Expanded(flex: 3, child: Text("Item Name", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black45))),
              Expanded(flex: 3, child: Text("Item Type", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black45))),
              Expanded(flex: 3, child: Text("Preservation", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black45))),
            ],
          ),
        ),
        const Divider(height: 1, color: Colors.black12),
        // Table rows
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: mockShelfLifeItems.length,
            separatorBuilder: (_, __) => const Divider(height: 1, indent: 24, endIndent: 24, color: Color(0x14000000)),
            itemBuilder: (context, index) {
              final item = mockShelfLifeItems[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: Text(item.id, style: const TextStyle(fontSize: 14))),
                    Expanded(flex: 3, child: Text(item.name, style: const TextStyle(fontSize: 14))),
                    Expanded(flex: 3, child: Text(item.type, style: const TextStyle(fontSize: 14))),
                    Expanded(flex: 3, child: Text(item.preservation, style: const TextStyle(fontSize: 14))),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
