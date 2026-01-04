import 'package:flutter/material.dart';

class WeekDaysRow extends StatelessWidget {
  const WeekDaysRow({super.key});

  static const days = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22, // 🔥 thoda kam bhi kar diya
      child: GridView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: days.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
        ),
        itemBuilder: (_, i) {
          return Align(
            alignment: Alignment.topCenter, // 🔥 KEY LINE
            child: Padding(
              padding: const EdgeInsets.only(top: 5), // fine tuning
              child: Text(
                days[i],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

