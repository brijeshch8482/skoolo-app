import 'package:flutter/material.dart';
import '../../../core/theme/app_gradients.dart';

class AttendanceHeader extends StatelessWidget {
  const AttendanceHeader({super.key});

  static const double headerHeight = 100;
  static const double imageWidth = 80;
  static const double imageHeight = 90;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        /// 🔵 HEADER BACKGROUND (BOTTOM LAYER)
        Container(
          height: headerHeight,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppGradients.blueHeader,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
          ),
        ),

        /// 🏷️ TOP BAR (ALWAYS ON TOP)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              height: 20,
              child: Row(
                children: [
                  /// 🔙 BACK
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.pop(context),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// 🏷️ TITLE
                  const Text(
                    'Attendance',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                ],
              ),
            ),
          ),
        ),

        /// 🖼️ RECTANGULAR IMAGE (BELOW TOP BAR)
        /// 🖼️ RECTANGULAR IMAGE + STUDENT INFO (ROW)
        Positioned(
          left: 30,
          top: headerHeight - 70, // overlap logic
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🖼️ IMAGE
              Container(
                width: imageWidth,
                height: imageHeight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage('assets/student.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              /// 👦 STUDENT NAME + CLASS
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SizedBox(height: 10), // vertical alignment with image
                  Text(
                    'Aryan Sharma',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Class 5 - A',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

      ],
    );
  }
}
