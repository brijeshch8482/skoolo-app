import 'package:flutter/material.dart';
import '../../../../widgets/student_info_card.dart';
import '../presenters/dashboard_presenter.dart';

class HomeStudentCardSection extends StatelessWidget {
  final DashboardPresenter dashboardPresenter;

  const HomeStudentCardSection({
    super.key,
    required this.dashboardPresenter,
  });

  @override
  Widget build(BuildContext context) {
    if (dashboardPresenter.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (dashboardPresenter.error != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          dashboardPresenter.error!,
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    final student = dashboardPresenter.studentPresenter.student;
    if (student == null) {

      return const SizedBox.shrink();
    }

    return StudentInfoCard(
      studentName: '${student.firstName} ${student.lastName}',
      studentClass:
      '${student.className}-${student.sectionName} • ${student.academicYear}',
      imageUrl: student.profilePhotoUrl ??
          'https://images.unsplash.com/photo-1607746882042-944635dfe10e',
      isPresent: true, // 🔒 attendance later
      schoolTime: '09:00 AM - 03:00 PM', // 🔒 timetable later
      nextClass: 'Mathematics (10:30 AM)', // 🔒 timetable later
    );
  }
}
