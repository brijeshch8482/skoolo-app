import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class StudentInfoCard extends StatelessWidget {
  final String studentName;
  final String studentClass;
  final String imageUrl;
  final bool isPresent;
  final String schoolTime;
  final String nextClass;

  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.studentClass,
    required this.imageUrl,
    required this.isPresent,
    required this.schoolTime,
    required this.nextClass,
  });

  @override
  Widget build(BuildContext context) {
    const double totalH = 165;
    const double rightGap = 3;

    // Content padding (photo space)
    const double contentLeftPad = 100;
    const double contentRightPad = 14;
    const double contentTopPad = 6;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: SizedBox(
        height: totalH,
        child: LayoutBuilder(
          builder: (context, c) {
            final h = c.maxHeight;           // = 165
            final blueH = h * 0.75;          // 75% back
            final whiteTop = blueH * 0.45;    // back ke half se start

            return Stack(
              clipBehavior: Clip.none,
              children: [
                /// BACK BLUE CARD (75% HEIGHT)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: blueH,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.textPrimary],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),

                /// WHITE CARD (starts from back-half -> full bottom)
                Positioned(
                  left: 0,
                  right: rightGap,
                  top: whiteTop,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        /// TOP CONTENT WITH PADDING
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            contentLeftPad,
                            contentTopPad,
                            contentRightPad,
                            0,
                          ),
                          child: Column(
                            children: [
                              /// PRESENT ROW + HARD LINE
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 20,
                                        width: 20,
                                        decoration: BoxDecoration(
                                          color: isPresent
                                              ? const Color(0xFF22B36A)
                                              : const Color(0xFFE53935),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          size: 16,
                                          color: isPresent
                                              ? const Color(0xFFE7F6EE)
                                              : const Color(0xFFFFEAEA),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          isPresent ? "Present Today" : "Absent Today",
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right, color: Colors.grey),
                                    ],
                                  ),

                                  /// hard shadow line
                                  Container(
                                    height: 1.2,
                                    margin: const EdgeInsets.only(top: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.30),
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              /// TIME ROW
                              Row(
                                children: [
                                  Container(
                                    height: 26,
                                    width: 26,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFF2F4F7),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.access_time,
                                      size: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      schoolTime,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const Spacer(),

                        /// NEXT CLASS (FULL WIDTH INSIDE WHITE CARD)
                        Container(
                          height: 28,
                          width: double.infinity,
                          margin: const EdgeInsets.fromLTRB(5, 0, 8, 5),
                          padding: const EdgeInsets.fromLTRB(5, 5, 12, 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF0FF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 24,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFCBD8FF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.menu_book_rounded,
                                  size: 16,
                                  color: Color(0xFF3F5BFF),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Next Class: $nextClass",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /// STUDENT IMAGE (over blue + white)
                Positioned(
                  left: 0,
                  top: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                      height: 125,
                      width: 90,
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                /// NAME & CLASS ON BLUE
                Positioned(
                  left: 110,
                  top: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        studentClass,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 13,
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
