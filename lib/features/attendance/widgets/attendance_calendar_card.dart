import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/attendance_model.dart';
import '../controllers/attendance_controller.dart';
import 'package:skoolo_app/core/constants/app_colors.dart';

class AttendanceCalendarCard extends StatelessWidget {
  final AttendanceController controller;

  const AttendanceCalendarCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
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
      child: Column(
        children: [
          // Month Selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  controller.changeMonth(DateTime(
                    controller.selectedMonth.year,
                    controller.selectedMonth.month - 1,
                  ));
                },
              ),
              Text(
                DateFormat("MMMM yyyy").format(controller.selectedMonth),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  controller.changeMonth(DateTime(
                    controller.selectedMonth.year,
                    controller.selectedMonth.month + 1,
                  ));
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Days Header (Mon, Tue...)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ["S", "M", "T", "W", "T", "F", "S"]
                .map((day) => SizedBox(
                      width: 32,
                      child: Text(
                        day,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),

          // Calendar Grid
          _buildCalendarGrid(),
          
          const SizedBox(height: 20),
          
          // Stats Summary (Pie Chart Placeholder)
          if (controller.stats != null) _buildStatsRow(controller.stats!),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final daysInMonth = DateUtils.getDaysInMonth(
        controller.selectedMonth.year, controller.selectedMonth.month);
    
    // Calculate offset: Sunday = 0, Monday = 1, etc.
    final firstDayOfMonth = DateTime(controller.selectedMonth.year, controller.selectedMonth.month, 1);
    final offset = firstDayOfMonth.weekday == 7 ? 0 : firstDayOfMonth.weekday;

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: daysInMonth + offset,
      itemBuilder: (context, index) {
        if (index < offset) return const SizedBox();

        final day = index - offset + 1;
        final date = DateTime(controller.selectedMonth.year, controller.selectedMonth.month, day);
        
        // Find Status
        final attendance = controller.monthlyData.firstWhere(
          (d) => d.date.day == day,
          orElse: () => AttendanceDay(date: date, status: AttendanceStatus.weekend),
        );

        return _buildDayCell(day, attendance.status);
      },
    );
  }

  Widget _buildDayCell(int day, AttendanceStatus status) {
    Color bgColor = Colors.transparent;
    Color textColor = Colors.black87;

    switch (status) {
      case AttendanceStatus.present:
        bgColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        break;
      case AttendanceStatus.absent:
        bgColor = Colors.red.shade100;
        textColor = Colors.red.shade800;
        break;
      case AttendanceStatus.late:
        bgColor = Colors.orange.shade100;
        textColor = Colors.orange.shade800;
        break;
      case AttendanceStatus.holiday:
        bgColor = Colors.blue.shade50;
        textColor = Colors.blue;
        break;
      default:
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        "$day",
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildStatsRow(AttendanceStats stats) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatItem("Present", stats.presentDays, Colors.green),
        _buildStatItem("Absent", stats.absentDays, Colors.red),
        _buildStatItem("Late", stats.lateDays, Colors.orange),
        _buildStatItem("Total %", stats.percentage.toInt(), Colors.blue),
      ],
    );
  }

  Widget _buildStatItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          "$value${label.contains('%') ? '%' : ''}",
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
