import 'package:flutter/material.dart';

class AttachmentTile extends StatelessWidget {
  final String title;
  final String size;

  const AttachmentTile({
    super.key,
    required this.title,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.picture_as_pdf, size: 36, color: Colors.red),
          const SizedBox(height: 4),
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(size, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}
