import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../controllers/homework_date_controller.dart';

class HomeworkDateSelector extends StatelessWidget {
  const HomeworkDateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeworkDateController>();
    final selected = controller.selectedDate;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _openCalendar(context, controller),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// ⬅️ PREVIOUS
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: controller.previousDay,
            ),

            /// 📅 DATE DISPLAY
            Expanded(
              child: Column(
                children: [
                  Text(
                    DateFormat('EEEE').format(selected),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    DateFormat('dd MMM yyyy').format(selected),
                    style: TextStyle(
                      fontSize: 12,
                      color: controller.isToday
                          ? Colors.blue
                          : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            /// ➡️ NEXT (DISABLED FOR FUTURE)
            IconButton(
              icon: const Icon(Icons.chevron_right),
              color: _isFuture(selected)
                  ? Colors.grey
                  : Colors.black,
              onPressed: controller.nextDay,
            ),
          ],
        ),
      ),
    );
  }

  bool _isFuture(DateTime date) {
    return date
        .add(const Duration(days: 1))
        .isAfter(DateTime.now());
  }

  Future<void> _openCalendar(
      BuildContext context,
      HomeworkDateController controller,
      ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 90)),
      lastDate: DateTime.now(), // 🚫 future blocked
    );

    if (picked != null) {
      controller.selectDate(picked);
    }
  }
}
