import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/constants/app_colors.dart';
import '../controllers/attendance_controller.dart';

class AttendanceSummaryCard extends StatelessWidget {
  const AttendanceSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AttendanceController>();
    final summary = controller.summary;

    /// 🔄 Loading / Empty state
    if (controller.isLoading || summary == null) {
      return Container(
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const CircularProgressIndicator(),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          /// 🔵 Attendance %
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 90,
                height: 90,
                child: CircularProgressIndicator(
                  value: summary.percentage / 100,
                  strokeWidth: 8,
                  color: AppColors.present,
                  backgroundColor: Colors.grey.shade200,
                ),
              ),
              Text(
                '${summary.percentage}%',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(width: 16),

          /// 📊 Counts
          Expanded(
            child: Column(
              children: [
                _SummaryRow(
                  label: 'Present',
                  value: summary.present.toString(),
                  color: AppColors.present,
                ),
                _SummaryRow(
                  label: 'Absent',
                  value: summary.absent.toString(),
                  color: AppColors.absent,
                ),
                _SummaryRow(
                  label: 'Leave',
                  value: summary.leave.toString(),
                  color: AppColors.leave,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryRow(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: color),
          const SizedBox(width: 8),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
