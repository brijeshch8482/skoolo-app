import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/widgets/collapsible_header_scaffold.dart';
import '../controllers/attendance_controller.dart';
import '../widgets/attendance_calendar_card.dart';
import '../widgets/attendance_history_list.dart';
import '../widgets/attendance_overview_card.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final controller = Provider.of<AttendanceController>(context, listen: false);
    _tabController = TabController(length: controller.tabs.length, vsync: this);

    Future.microtask(() => controller.loadAttendance());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AttendanceController>(context);

    return CollapsibleHeaderScaffold(
      title: "Attendance",
      tabs: controller.tabs,
      tabController: _tabController,
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                // 1. Overview Tab
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 80),
                    child: Column(
                      children: [
                        // 🔥 Added the new Overview Card
                        if (controller.stats != null)
                          AttendanceOverviewCard(
                            stats: controller.stats!,
                            month: controller.selectedMonth,
                          ),
                        
                        // Calendar Card (kept below)
                        AttendanceCalendarCard(controller: controller),
                      ],
                    ),
                  ),
                ),
                
                // 2. History Tab
                AttendanceHistoryList(controller: controller),
              ],
            ),
    );
  }
}
