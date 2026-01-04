import 'package:flutter/material.dart';
import '../../models/home_category.dart';
import 'home_category_card.dart';

class HomeCategoryGrid extends StatelessWidget {
  const HomeCategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      HomeCategory(
        title: "Homework",
        icon: Icons.menu_book,
        iconBg: Colors.redAccent,
        onTap: () {},
      ),
      HomeCategory(
        title: "Assignments",
        icon: Icons.assignment,
        iconBg: Colors.blueAccent,
        onTap: () {},
      ),
      HomeCategory(
        title: "Attendance",
        icon: Icons.calendar_today,
        iconBg: Colors.green,
        onTap: () {},
      ),
      HomeCategory(
        title: "Class Test",
        icon: Icons.science,
        iconBg: Colors.teal,
        onTap: () {},
      ),
      HomeCategory(
        title: "Announcements",
        icon: Icons.campaign,
        iconBg: Colors.orange,
        badge: 2,
        onTap: () {},
      ),
      HomeCategory(
        title: "Calendar",
        icon: Icons.event,
        iconBg: Colors.blue,
        badge: 2,
        onTap: () {},
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (_, index) {
          return HomeCategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
