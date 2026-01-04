import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/attendance_model.dart';
import '../controllers/attendance_controller.dart';

class AttendanceHistoryList extends StatelessWidget {
  final AttendanceController controller;

  const AttendanceHistoryList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    // Only show Absent or Late days
    final history = controller.monthlyData
        .where((d) => d.status == AttendanceStatus.absent || d.status == AttendanceStatus.late)
        .toList();

    // Sort by Date Descending
    history.sort((a, b) => b.date.compareTo(a.date));

    if (history.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 80, color: Colors.green.shade200),
            const SizedBox(height: 16),
            Text(
              "No absent/late records found!",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 80, left: 16, right: 16),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final item = history[index];
        return _buildHistoryItem(item);
      },
    );
  }

  Widget _buildHistoryItem(AttendanceDay item) {
    final isAbsent = item.status == AttendanceStatus.absent;
    final color = isAbsent ? Colors.red : Colors.orange;
    final icon = isAbsent ? Icons.cancel : Icons.access_time;
    final title = isAbsent ? "Absent" : "Late Arrival";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color.shade700,
                  ),
                ),
                if (item.remarks != null)
                  Text(
                    item.remarks!,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
              ],
            ),
          ),
          Text(
            DateFormat("MMM dd").format(item.date),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
