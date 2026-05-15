import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../Models/order_model.dart';

class EmployeePage extends StatefulWidget {
  const EmployeePage({super.key});

  @override
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  int _selectedSubTab = 0;
  final Set<int> _expandedOrders = {1}; // second card expanded by default

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Sub-tabs: Running Orders | Ala Carte Menu
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _buildSubTab("Runing Orders", 0),
              const SizedBox(width: 24),
              _buildSubTab("Ala Carte Menu", 1),
            ],
          ),
        ),
        const Divider(height: 1, color: Colors.black12),
        // Content
        Expanded(
          child: _selectedSubTab == 0
              ? _buildRunningOrders()
              : const Center(child: Text("Ala Carte Menu", style: TextStyle(color: Colors.black38))),
        ),
      ],
    );
  }

  Widget _buildSubTab(String label, int index) {
    final isSelected = _selectedSubTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedSubTab = index),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? Colors.black : Colors.black45,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 2,
            width: label.length * 7.5,
            color: isSelected ? Colors.black : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildRunningOrders() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      itemCount: mockOrders.length,
      itemBuilder: (context, index) {
        return _buildOrderCard(mockOrders[index], index);
      },
    );
  }

  Widget _buildOrderCard(OrderModel order, int index) {
    final isExpanded = _expandedOrders.contains(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black.withAlpha(20)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                _buildHeaderCell("Order Id", order.id),
                _buildDivider(),
                _buildHeaderCell("Room", order.room),
                _buildDivider(),
                _buildHeaderCell("Order Status", order.status),
                _buildDivider(),
                _buildHeaderCell("Timer", order.timer),
              ],
            ),
          ),
          // Expand/collapse chevron
          GestureDetector(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedOrders.remove(index);
                } else {
                  _expandedOrders.add(index);
                }
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4),
              alignment: Alignment.center,
              child: Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                color: Colors.black26,
                size: 20,
              ),
            ),
          ),
          // Expanded content
          if (isExpanded) ...[
            const Divider(height: 1, color: Colors.black12),
            // Second header row (repeated like Figma)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  _buildHeaderCell("Order Id", order.id),
                  _buildDivider(),
                  _buildHeaderCell("Room", order.room),
                  _buildDivider(),
                  _buildHeaderCell("Order Status", order.status),
                  _buildDivider(),
                  _buildHeaderCell("Timer", order.timer),
                ],
              ),
            ),
            const SizedBox(height: 4),
            // Items table header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildTableLabel("Item Name", flex: 3),
                  _buildDivider(),
                  _buildTableLabel("Quantity", flex: 2),
                  _buildDivider(),
                  _buildTableLabel("Assigned", flex: 2),
                  _buildDivider(),
                  _buildTableLabel("Status", flex: 2),
                ],
              ),
            ),
            const SizedBox(height: 4),
            // Items rows
            ...order.items.map((item) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(item.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  ),
                  Container(width: 1, height: 16, color: Colors.black12),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: Text(item.quantity, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  ),
                  Container(width: 1, height: 16, color: Colors.black12),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item.assigned,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: item.assigned == "Assign" ? const Color(0xFF0F9D58) : Colors.black87,
                      ),
                    ),
                  ),
                  Container(width: 1, height: 16, color: Colors.black12),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: Text(item.status, style: const TextStyle(fontSize: 13)),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 12),
            // Cancel Order button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black26),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text("Cancel Order", style: TextStyle(color: Colors.black87, fontSize: 13)),
                ),
              ),
            ),
            // Bottom chevron
            GestureDetector(
              onTap: () => setState(() => _expandedOrders.remove(index)),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 4),
                alignment: Alignment.center,
                child: const Icon(Icons.keyboard_arrow_up, color: Colors.black26, size: 20),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.black45)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.black12,
    );
  }

  Widget _buildTableLabel(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(text, style: const TextStyle(fontSize: 11, color: Colors.black38)),
    );
  }
}
