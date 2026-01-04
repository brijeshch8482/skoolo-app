import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'image_preview.dart';

class HomeworkSubjectCard extends StatelessWidget {
  final String subject;
  final String teacher;
  final Color subjectColor;
  final String instructions;
  final String? imageUrl; // 👈 attachment image

  const HomeworkSubjectCard({
    super.key,
    required this.subject,
    required this.teacher,
    required this.subjectColor,
    required this.instructions,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 SUBJECT + TEACHER + IMAGE
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// SUBJECT CHIP
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: subjectColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  subject.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              /// TEACHER NAME
              Expanded(
                child: Text(
                  teacher,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              /// 📸 IMAGE ATTACHMENT ICON
              if (imageUrl != null)
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ImagePreview(imageUrl: imageUrl!),
                      ),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(
                      Icons.image_outlined,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          /// 🔹 HOMEWORK INSTRUCTIONS
          Text(
            instructions,
            style: const TextStyle(
              fontSize: 14,
              height: 1.45,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
