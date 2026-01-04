import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skoolo_app/core/theme/app_gradients.dart';
import 'package:skoolo_app/widgets/status_bar_wrapper.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/homework_date_controller.dart';
import '../widgets/homework_date_selector.dart';
import '../widgets/homework_subject_card.dart';

class HomeworkScreen extends StatelessWidget {
  const HomeworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeworkDateController>();

    return StatusBarWrapper(
        backgroundGradient: AppGradients.blueHeader,
      child: Column(
        children: [
          /// 🔵 TOP BLUE HEADER (DATE SELECTOR)
          Container(
            decoration: BoxDecoration(gradient: AppGradients.blueHeader),
            padding: const EdgeInsets.only(
              top: 2,
              bottom: 10,
              left: 12,
              right: 12,
            ),
            child: Row(
              children: [
                /// 🔙 BACK BUTTON
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.of(context).pop(); // or AppRouter.pop()
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(
                      Icons.arrow_back,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                /// 📅 DATE SELECTOR
                const Expanded(
                  child: HomeworkDateSelector(),
                ),
              ],
            ),

          ),

          /// 📚 HOMEWORK LIST (SCROLLABLE)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                HomeworkSubjectCard(
                  subject: "Maths",
                  teacher: "Mrs. Sharma",
                  subjectColor: AppColors.maths,
                  instructions:
                  "Exercise 5C se Q1-5 solve karo.\n"
                      "(1) 245 + 376\n"
                      "(2) 1348 × 6\n"
                      "(3) 7542 ÷ 7",
                  imageUrl:
                  "https://images.unsplash.com/photo-1581090700227-1e37b190418e",
                ),
                HomeworkSubjectCard(
                  subject: "Science",
                  teacher: "Mr. Verma",
                  subjectColor: AppColors.science,
                  instructions:
                  "Read Chapter 6 'The Solar System' aur notebook me 5 facts likho.",
                  imageUrl: "https://images.unsplash.com/photo-1532187863486-abf9dbad1b69",
                ),
                HomeworkSubjectCard(
                  subject: "English",
                  teacher: "Ms. Kapoor",
                  subjectColor: AppColors.english,
                  instructions:
                  "Write an essay on the topic 'My Favourite Festival'.",
                  imageUrl: "https://images.unsplash.com/photo-1519682337058-a94d519337bc",
                ),
              ],
            ),
          ),

          /// 🔔 BOTTOM SUMMARY
          // Container(
          //   padding: const EdgeInsets.all(14),
          //   decoration: const BoxDecoration(
          //     color: Colors.white,
          //     borderRadius:
          //     BorderRadius.vertical(top: Radius.circular(20)),
          //   ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: const [
          //       Text(
          //         "🔔 3 Homework pending",
          //         style: TextStyle(
          //           fontSize: 16,
          //           fontWeight: FontWeight.w600,
          //         ),
          //       ),
          //       Icon(Icons.arrow_forward_ios, size: 16),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
