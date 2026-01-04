import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/constants/app_colors.dart';
import 'package:skoolo_app/core/widgets/collapsible_header_scaffold.dart';
import '../controllers/timetable_controller.dart';
import '../widgets/timetable_card.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final controller = Provider.of<TimetableController>(context, listen: false);

    _tabController = TabController(length: controller.days.length, vsync: this);

    // Auto-select current day
    int currentWeekday = DateTime.now().weekday;
    if (currentWeekday <= 6) {
      _tabController.index = currentWeekday - 1;
    }

    Future.microtask(() => controller.loadTimetable());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TimetableController>(context);

    return CollapsibleHeaderScaffold(
      title: "Class Timetable",
      tabs: controller.days,
      tabController: _tabController,
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: controller.days
                  .map((day) => _buildTimetableList(controller, day))
                  .toList(),
            ),
    );
  }

  Widget _buildTimetableList(TimetableController controller, String day) {
    final schedule = controller.timetable[day] ?? [];

    if (schedule.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_busy, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text("No classes scheduled",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
          ],
        ),
      );
    }

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 80),
        itemCount: schedule.length,
        itemBuilder: (context, index) {
          return TimetableCard(entry: schedule[index]);
        },
      ),
    );
  }
}
