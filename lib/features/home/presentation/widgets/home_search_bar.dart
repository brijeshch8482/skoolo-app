import 'package:flutter/material.dart';

class HomeSearchBar extends StatelessWidget {
  final bool compact;
  const HomeSearchBar({super.key, required this.compact});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(compact ? 12 : 16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const Row(
        children: [
          Icon(Icons.search),
          SizedBox(width: 8),
          Expanded(child: Text("Search...")),
          Icon(Icons.mic_none),
        ],
      ),
    );
  }
}
