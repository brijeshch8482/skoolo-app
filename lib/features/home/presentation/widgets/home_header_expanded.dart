import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'home_chip.dart';

class HomeHeaderExpanded extends StatelessWidget {
  final double opacity;
  final Color contentColor;

  const HomeHeaderExpanded({
    super.key,
    required this.opacity,
    required this.contentColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color subTitleColor =
    contentColor == Colors.white ? Colors.white70 : Colors.black54;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 5),
      child: AnimatedOpacity(
        opacity: opacity,
        duration: const Duration(milliseconds: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // NAME + ADDRESS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Welcome back!",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: contentColor,
                          height: 1.1, // 👈 vertical tight
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "DPS Public School",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: subTitleColor,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                // RIGHT ICON
                Icon(Icons.notifications_none, color: contentColor),
              ],
            ),

            // const SizedBox(height: 6),

            // const SizedBox(height: 14),
            // Wrap(
            //   spacing: 8,
            //   children: const [
            //     HomeChip("Free Delivery"),
            //     HomeChip("Offers"),
            //     HomeChip("Fast"),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
