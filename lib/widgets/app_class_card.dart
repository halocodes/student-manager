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
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .09),
              blurRadius: 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: Container(
                height: 60,
                width: 60,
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
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 10),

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
                            fontSize: 15,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: "$currentStudents  /  $totalStudents",
                          style: const TextStyle(
                            letterSpacing: -1,
                            fontSize: 14,
                            color: AppColors.primary
                          ),
                        ),
                        const TextSpan(
                          text: " Students",
                          style: TextStyle(
                            fontSize: 14,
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
                size: 26,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}