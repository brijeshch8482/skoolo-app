import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/attendance_model.dart';

class AttendanceOverviewCard extends StatelessWidget {
  final AttendanceStats stats;
  final DateTime month;

  const AttendanceOverviewCard({
    super.key,
    required this.stats,
    required this.month,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate percentage
    final double percent = stats.percentage / 100.0;
    final String monthStr = DateFormat('MMMM yyyy').format(month);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0), 
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left: Circular Indicator
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 90,
                      width: 90,
                      child: CircularProgressIndicator(
                        value: percent,
                        backgroundColor: Colors.grey.shade100,
                        color: _getColor(percent),
                        strokeWidth: 8,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Text(
                      "${stats.percentage.toInt()}%",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _getColor(percent),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  monthStr,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey.shade700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Right: Stats List
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Attendance This Month",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                _buildStatRow(
                  label: "Present",
                  count: stats.presentDays,
                  color: Colors.green,
                  icon: Icons.check_circle,
                ),
                const SizedBox(height: 8),
                _buildStatRow(
                  label: "Absent",
                  count: stats.absentDays,
                  color: Colors.red,
                  icon: Icons.cancel,
                ),
                const SizedBox(height: 8),
                _buildStatRow(
                  label: "Late / Leave",
                  count: stats.lateDays, 
                  color: Colors.orange,
                  icon: Icons.remove_circle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getColor(double percent) {
    if (percent >= 0.75) return Colors.green;
    if (percent >= 0.50) return Colors.orange;
    return Colors.red;
  }

  Widget _buildStatRow({
    required String label,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87.withOpacity(0.8),
                fontSize: 13,
              ),
            ),
          ),
          Text(
            "$count",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, size: 16, color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
