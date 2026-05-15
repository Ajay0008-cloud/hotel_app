import 'package:flutter/material.dart';

class BuffetWidget extends StatelessWidget {
  final String title;
  final String prepTime;
  final String serveTime;
  final List<String> links;

  const BuffetWidget({
    super.key,
    required this.title,
    required this.prepTime,
    required this.serveTime,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 80,
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              border: Border(right: BorderSide(color: Colors.black12)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title.split(' - ')[0], textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                const Text("Course/L/M", style: TextStyle(fontSize: 8, color: Colors.green)),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: Colors.black12)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title.split(' - ')[1], style: const TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text("Preparation Time", style: TextStyle(fontSize: 10, color: Colors.black54)),
                          Text(prepTime, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          Text(links.isNotEmpty ? links[0] : "", style: const TextStyle(fontSize: 10, color: Colors.green, decoration: TextDecoration.underline)),
                        ],
                      ),
                      Column(
                        children: [
                          const Text("Serve Time", style: TextStyle(fontSize: 10, color: Colors.black54)),
                          Text(serveTime, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          if (links.length > 1)
                            Text(links[1], style: const TextStyle(fontSize: 10, color: Colors.green, decoration: TextDecoration.underline)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 100,
            alignment: Alignment.center,
            child: const Text("Lunch", style: TextStyle(fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}
