import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:skoolo_app/core/constants/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../routes/app_router.dart';
import '../../../../routes/route_names.dart';
import '../../../dashboard/presentation/presenters/dashboard_presenter.dart';
import '../../../dashboard/presentation/widgets/home_student_card_section.dart';
import '../../models/home_category.dart';
import '../widgets/bus_tracking_wide_tile.dart';
import '../widgets/home_alert_section.dart';
import '../widgets/home_category_card.dart';
import '../widgets/home_header_expanded.dart';
import '../../../../core/widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _controller = ScrollController();
  final DashboardPresenter _dashboardPresenter = DashboardPresenter();

  double _t = 0;
  static const double _expandedHeight = 240;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
    _dashboardPresenter.loadDashboard(); // 🔥 SINGLE ENTRY POINT
  }

  void _onScroll() {
    final maxOffset = _expandedHeight - kToolbarHeight;
    final value = (_controller.offset / maxOffset).clamp(0.0, 1.0);
    if (value != _t) setState(() => _t = value);
  }

  @override
  void dispose() {
    _controller.dispose();
    _dashboardPresenter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double statusH = MediaQuery.of(context).padding.top;

    final double fastT = Curves.fastOutSlowIn
        .transform((_t * 4.0).clamp(0.0, 1.0));

    final Gradient bgGradient = AppGradients.headerGradient(fastT);


    final double bgHeight = lerpDouble(200, 120, fastT)!;
    final Color contentColor = fastT > 0.55 ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: AnimatedBuilder(
        animation: _dashboardPresenter,
        builder: (context, _) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: fastT > 0.55
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light,
            child: Stack(
              children: [
                /// 🔹 BACKGROUND
                Container(
                  height: bgHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: bgGradient,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                ),

                /// 🔹 STATUS BAR STRIP
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: statusH,
                  child: Container(decoration: BoxDecoration(gradient: bgGradient)),
                ),

                /// 🔹 CONTENT
                Padding(
                  padding: EdgeInsets.only(top: statusH),
                  child: CustomScrollView(
                    controller: _controller,
                    slivers: [
                      SliverToBoxAdapter(
                        child: HomeHeaderExpanded(
                          opacity: 1 - fastT,
                          contentColor: contentColor,
                        ),
                      ),

                      /// 🔥 SEARCH BAR
                      // HomeSearchSliver(
                      //   compact: _t > 0.30,
                      //   topInset: 0,
                      // ),

                      /// 🔥 STUDENT CARD (API DATA)
                      SliverToBoxAdapter(
                        child: HomeStudentCardSection(
                          dashboardPresenter: _dashboardPresenter,
                        ),
                      ),


                      SliverToBoxAdapter(
                        child: SizedBox(height: 10,),
                      ),
                      /// 🔹 GRID
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverGrid(
                          delegate: SliverChildListDelegate(
                            [

                              /// 📘 ACADEMICS
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Homework",
                                  icon: Icons.menu_book,
                                  iconBg: Colors.deepOrange,
                                  onTap: () => AppRouter.push(RouteNames.homework),
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Classwork",
                                  icon: Icons.auto_stories,
                                  iconBg: Colors.indigo,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Attendance",
                                  icon: Icons.calendar_today,
                                  iconBg: Colors.green,
                                  onTap: () => AppRouter.push(RouteNames.attendance),
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Timetable",
                                  icon: Icons.schedule,
                                  iconBg: Colors.blueGrey,
                                  onTap: () {},
                                ),
                              ),

                              /// 📝 EXAMS & PERFORMANCE
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Exams",
                                  icon: Icons.assignment_turned_in,
                                  iconBg: Colors.blue,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Results",
                                  icon: Icons.bar_chart,
                                  iconBg: Colors.purple,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Class Test",
                                  icon: Icons.science,
                                  iconBg: Colors.teal,
                                  onTap: () {},
                                ),
                              ),

                              /// 📢 COMMUNICATION
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Announcements",
                                  icon: Icons.campaign,
                                  iconBg: Colors.orange,
                                  badge: 2,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Messages",
                                  icon: Icons.chat_bubble_outline,
                                  iconBg: Colors.cyan,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "PTM",
                                  icon: Icons.groups,
                                  iconBg: Colors.brown,
                                  onTap: () {},
                                ),
                              ),

                              /// 🚌 TRANSPORT & SAFETY
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Bus",
                                  icon: Icons.directions_bus,
                                  iconBg: Colors.lightBlue,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Safety",
                                  icon: Icons.shield,
                                  iconBg: Colors.redAccent,
                                  badge: 1,
                                  onTap: () {},
                                ),
                              ),

                              /// 💰 ADMIN
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Fees",
                                  icon: Icons.payments,
                                  iconBg: Colors.greenAccent,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Library",
                                  icon: Icons.local_library,
                                  iconBg: Colors.deepPurpleAccent,
                                  onTap: () {},
                                ),
                              ),

                              /// 👤 PROFILE
                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Profile",
                                  icon: Icons.person,
                                  iconBg: Colors.blueGrey,
                                  onTap: () {},
                                ),
                              ),

                              HomeCategoryCard(
                                category: HomeCategory(
                                  title: "Performance",
                                  icon: Icons.trending_up,
                                  iconBg: Colors.pinkAccent,
                                  onTap: () {},
                                ),
                              ),
                            ],
                          ),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.95,
                          ),
                        ),
                      ),


                      SliverToBoxAdapter(
                        child: BusTrackingWideTile(
                          isBusActive: true, /***student.busStatus == "ACTIVE", // from API ***/
                          onTap: () {
                            // AppRouter.push(RouteNames.busTracking);
                          },
                        ),

                      ),


                      /// Simple SECTION TILES
                      // const SectionTitle("Alerts..."),
                      /// HOME ALERT SECTION
                      SliverToBoxAdapter(
                        child: HomeAlertsSection(
                          alerts: _dashboardPresenter.homeAlerts,
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

}
