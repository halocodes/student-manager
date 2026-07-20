import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/border_radius.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/features/class/students/models/student.dart';
import 'package:student_manager/features/class/students/state/student_provider.dart';
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_dialog.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/student_info_tile.dart';

class StudentDetailsScreen extends StatelessWidget {
  const StudentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = ModalRoute.of(context)!.settings.arguments as Student;

    final provider = context.watch<StudentProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.page,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(children: [AppBackButton()]),
                Align(
                  alignment: AlignmentGeometry.center,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: student.imageUrl != null
                        ? AssetImage(student.imageUrl!)
                        : null,
                    child: student.imageUrl == null
                        ? const Icon(Icons.person, size: 90)
                        : null,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  student.name,
                  style: AppTextStyle.headline3.copyWith(
                    letterSpacing: -0.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text(
                  student.email,
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    student.grade,
                    style: AppTextStyle.headline3.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),

                StudentInfoCard(
                  items: [
                    InfoItem(
                      label: 'Date of Birth',
                      value: student.dateOfBirth,
                    ),
                    InfoItem(label: 'Phone', value: student.phone),
                    InfoItem(label: 'Address', value: student.address),
                    InfoItem(label: 'Guardian', value: student.gaurdianName),
                    InfoItem(label: 'Joined', value: student.joinedDate),
                  ],
                ),
                SizedBox(height: AppSpacing.lg),

                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        text: 'Edit',
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushNamed('/edit-student', arguments: student);
                        },
                      ),
                    ),
                    SizedBox(width: 12),

                    Expanded(
                      child: AppButton(
                        isLoading: provider.isDeleting,
                        text: 'Delete',
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (ctx) {
                              return DeleteDialog(
                                title: 'Delete Student',
                                studentName: student.name,
                                onDelete: () async {
                                  Navigator.pop(context);

                                  final success = await provider.deleteStudent(
                                    student.id!,
                                  );
                                  if (success) {
                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (ctx) {
                                        return AppSuccessDialog(
                                          title: 'Student Deleted',
                                          message:
                                              'Student has been deleted successfully',
                                        );
                                      },
                                    );
                                    if (!context.mounted) return;

                                    Navigator.pop(context);
                                  } else {
                                    if (!context.mounted) return;
                                    final messenger = ScaffoldMessenger.of(
                                      context,
                                    );
                                    messenger.hideCurrentMaterialBanner();
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          provider.error ??
                                              'Something went wrong',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              );
                            },
                          );
                        },
                        backgroundColor: context.color.error,
                        icon: Icons.delete,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
