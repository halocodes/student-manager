import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';

class AppClassCard extends StatelessWidget {
  const AppClassCard({
    super.key,
    required this.title,
    required this.teacherName,
    required this.currentStudents,
    required this.totalStudents,
    required this.avatar,
    this.onTap,
    this.icon = Icons.menu_book_rounded,
  });

  final String title;
  final String teacherName;
  final int currentStudents;
  final int totalStudents;
  final ImageProvider avatar;
  final VoidCallback? onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .05),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: Container(
                height: 58,
                width: 58,
                decoration: const BoxDecoration(
                  color: Color(0xff635BFF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      letterSpacing: -1,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundImage: avatar,
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          teacherName,
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: "$currentStudents  /  $totalStudents",
                          style: const TextStyle(
                            letterSpacing: -1,
                            fontSize: 17,
                            color: AppColors.primary
                          ),
                        ),
                        const TextSpan(
                          text: " Students",
                          style: TextStyle(
                            fontSize: 17,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            const Padding(
              padding: EdgeInsets.only(top: 32),
              child: Icon(
                Icons.chevron_right_rounded,
                size: 32,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}