import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/constants/app_colors.dart';
import 'package:skoolo_app/widgets/status_bar_wrapper.dart';
import '../../../core/theme/app_gradients.dart';
import '../controllers/attendance_controller.dart';
import '../widgets/attendance_header.dart';
import '../widgets/attendance_summary_card.dart';
import '../widgets/attendance_calendar.dart';
import '../widgets/attendance_legend.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AttendanceController>();

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: StatusBarWrapper(
        backgroundGradient: AppGradients.blueHeader,
        child: Column(
          children: [
            const AttendanceHeader(),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const AttendanceSummaryCard(),
                    const SizedBox(height: 16),
                    AttendanceCalendar(),
                    const SizedBox(height: 16),
                    const AttendanceLegend(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
