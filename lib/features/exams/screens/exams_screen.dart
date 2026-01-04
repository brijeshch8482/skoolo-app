import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/widgets/collapsible_header_scaffold.dart';
import 'package:intl/intl.dart'; // For date formatting
import '../controllers/exams_controller.dart';
import '../models/exam_model.dart';
import '../widgets/exam_card.dart';

class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final controller = Provider.of<ExamsController>(context, listen: false);
    _tabController = TabController(length: controller.tabs.length, vsync: this);

    Future.microtask(() => controller.loadExams());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ExamsController>(context);

    return CollapsibleHeaderScaffold(
      title: "Exams",
      tabs: controller.tabs,
      tabController: _tabController,
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                // 1. Upcoming: Timeline View (Students want to know what's next immediately)
                _buildUpcomingList(controller.upcomingExams),
                
                // 2. Past: Grouped View (Students want to see history folder-wise)
                _buildPastGroupedList(controller.pastExams),
              ],
            ),
    );
  }

  /// 🔥 UPCOMING: Flat List (Timeline Style)
  Widget _buildUpcomingList(List<ExamModel> exams) {
    if (exams.isEmpty) {
      return _buildEmptyState("No upcoming exams");
    }

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 80),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          // Optional: Add a "Next Up" header for the first item
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 12, left: 4),
                  child: Text("Next Paper", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                ),
                ExamCard(exam: exams[index]),
              ],
            );
          }
          return ExamCard(exam: exams[index]);
        },
      ),
    );
  }

  /// 🔥 PAST: Grouped by Exam Type (Accordion Style)
  Widget _buildPastGroupedList(List<ExamModel> exams) {
    if (exams.isEmpty) {
      return _buildEmptyState("No past exams found");
    }

    // 1. Grouping Logic: Map<String, List<ExamModel>>
    final Map<String, List<ExamModel>> groupedExams = {};
    for (var exam in exams) {
      if (!groupedExams.containsKey(exam.type)) {
        groupedExams[exam.type] = [];
      }
      groupedExams[exam.type]!.add(exam);
    }

    // 2. Build List of Expansion Tiles
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 80),
        itemCount: groupedExams.keys.length,
        itemBuilder: (context, index) {
          final String examType = groupedExams.keys.elementAt(index);
          final List<ExamModel> examList = groupedExams[examType]!;
          
          return _buildGroupCard(examType, examList);
        },
      ),
    );
  }

  Widget _buildGroupCard(String title, List<ExamModel> exams) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias, // 🔥 Fix: Clips ripple effect
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 0.5), // 🔥 Fix: Border instead of Shadow
        // boxShadow: [ ... removed ... ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false, // Keep closed by default to save space
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.folder_open, color: Colors.blue, size: 20),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Text(
            "${exams.length} Papers • ${_formatDateRange(exams)}",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          children: exams.map((exam) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: ExamCard(exam: exam),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Helper to show date range (e.g., "May 10 - May 20")
  String _formatDateRange(List<ExamModel> exams) {
    if (exams.isEmpty) return "";
    // Sort just in case
    exams.sort((a, b) => a.date.compareTo(b.date));
    final start = DateFormat("MMM d").format(exams.first.date);
    final end = DateFormat("MMM d").format(exams.last.date);
    if (start == end) return start;
    return "$start - $end";
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_turned_in_outlined, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
