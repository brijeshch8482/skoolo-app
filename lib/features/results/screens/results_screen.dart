import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/widgets/collapsible_header_scaffold.dart';
import '../controllers/results_controller.dart';
import '../widgets/result_list_card.dart';
import '../widgets/result_overview_card.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final controller = Provider.of<ResultsController>(context, listen: false);
    _tabController = TabController(length: controller.tabs.length, vsync: this);

    Future.microtask(() => controller.loadResults());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ResultsController>(context);

    return CollapsibleHeaderScaffold(
      title: "Results",
      tabs: controller.tabs,
      tabController: _tabController,
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                // 1. Overview Tab
                _buildOverviewTab(controller),
                
                // 2. Details Tab
                _buildDetailsTab(controller),
              ],
            ),
    );
  }

  Widget _buildOverviewTab(ResultsController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        children: [
          const ResultOverviewCard(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Exams", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ),
          ...controller.results.map((result) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ResultListCard(result: result),
          )),
        ],
      ),
    );
  }

  Widget _buildDetailsTab(ResultsController controller) {
    if (controller.results.isEmpty) {
      return const Center(child: Text("No results found"));
    }

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 80),
        itemCount: controller.results.length,
        itemBuilder: (context, index) {
          return ResultListCard(result: controller.results[index]);
        },
      ),
    );
  }
}
