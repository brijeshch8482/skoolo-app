import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skoolo_app/core/constants/app_colors.dart';
import 'package:skoolo_app/core/theme/app_gradients.dart';

class CollapsibleHeaderScaffold extends StatefulWidget {
  final String title;
  final Widget body;
  final List<String> tabs;
  final TabController tabController;
  final VoidCallback? onBackPressed;

  const CollapsibleHeaderScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.tabs,
    required this.tabController,
    this.onBackPressed,
  });

  @override
  State<CollapsibleHeaderScaffold> createState() => _CollapsibleHeaderScaffoldState();
}

class _CollapsibleHeaderScaffoldState extends State<CollapsibleHeaderScaffold> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 Dynamic Height Calculation
    final double topPadding = MediaQuery.of(context).padding.top;
    final double minHeight = kToolbarHeight + 30 + topPadding; // StatusBar + Toolbar + TabBar
    final double expandedHeight = minHeight + 8; // Add scroll space

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverPersistentHeader(
              pinned: true,
              delegate: _CommonHeaderDelegate(
                title: widget.title,
                tabs: widget.tabs,
                tabController: widget.tabController,
                expandedHeight: expandedHeight,
                minHeight: minHeight,
                topPadding: topPadding,
                onBackPressed: widget.onBackPressed,
              ),
            ),
          ];
        },
        body: widget.body,
      ),
    );
  }
}

class _CommonHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String title;
  final List<String> tabs;
  final TabController tabController;
  final double expandedHeight;
  final double minHeight;
  final double topPadding;
  final VoidCallback? onBackPressed;

  _CommonHeaderDelegate({
    required this.title,
    required this.tabs,
    required this.tabController,
    required this.expandedHeight,
    required this.minHeight,
    required this.topPadding,
    this.onBackPressed,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    
    // 0.0 -> Expanded, 1.0 -> Collapsed
    final double progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    
    // Switch text color to black when scrolled halfway up
    final bool isCollapsed = progress > 0.5;
    final Color contentColor = isCollapsed ? Colors.black : Colors.white;

    // 🔥 Update Status Bar Color based on background
    final SystemUiOverlayStyle overlayStyle = isCollapsed
        ? SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent)
        : SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent);
    
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // Base color (revealed when gradient fades)
          boxShadow: isCollapsed
              ? [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Blue Gradient Background (Fades out)
            Opacity(
              opacity: (1.0 - progress).clamp(0.0, 1.0),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppGradients.blueHeader,
                ),
              ),
            ),
  
            // 2. Content (AppBar + TabBar)
            Column(
              children: [
                SizedBox(height: topPadding), // Handle Status Bar
                
                // Custom AppBar
                SizedBox(
                  height: kToolbarHeight,
                  child: NavigationToolbar(
                    leading: IconButton(
                      icon: Icon(Icons.arrow_back, color: contentColor),
                      onPressed: onBackPressed ?? () => Navigator.pop(context),
                    ),
                    middle: Text(
                      title,
                      style: TextStyle(
                        color: contentColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    centerMiddle: true,
                  ),
                ),
                
                // TabBar
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: TabBar(
                      controller: tabController,
                      isScrollable: true,
                      labelColor: contentColor, 
                      unselectedLabelColor: contentColor.withOpacity(0.6),
                      indicatorColor: contentColor,
                      indicatorWeight: 3,
                      labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      tabs: tabs.map((day) => Tab(text: day)).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  double get maxExtent => expandedHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(covariant _CommonHeaderDelegate oldDelegate) {
    return oldDelegate.tabController != tabController ||
           oldDelegate.title != title ||
           oldDelegate.tabs != tabs;
  }
}
