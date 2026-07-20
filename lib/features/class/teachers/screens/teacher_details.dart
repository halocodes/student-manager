import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/routes/app_routes.dart';
import 'package:student_manager/features/class/teachers/models/teacher.dart';
import 'package:student_manager/features/class/teachers/state/teacher_provider.dart';
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_dialog.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/class_tiles.dart';
import 'package:student_manager/widgets/teacher_info_card.dart';

class TeacherDetails extends StatelessWidget {
  const TeacherDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final teacher = ModalRoute.of(context)!.settings.arguments as Teacher;

    final provider = context.watch<TeacherProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBackButton(),
                    Text('Teacher Details', style: AppTextStyle.headline3),
                    Icon(Icons.more_vert, size: 30),
                  ],
                ),

                // SizedBox(height: 30),
                TeacherInfoCard(
                  image: teacher.imageUrl != null
                      ? AssetImage(teacher.imageUrl!)
                      : null,
                  name: teacher.name,
                  subject: teacher.subject,
                  email: teacher.email,
                  phone: teacher.phoneNumber,
                  experience: teacher.yearsOfExperience,
                ),

                SizedBox(height: 20),

                ClassTiles(
                  title: 'Assigned Classes',
                  items: [
                    ClassInfoItem(
                      prefixValue: Icons.book,
                      label: 'JSS 1A',
                      suffixIcon: Icons.arrow_right_alt,
                    ),
                    ClassInfoItem(
                      prefixValue: Icons.book,
                      label: 'JSS 2B',
                      suffixIcon: Icons.arrow_right_alt,
                    ),
                    ClassInfoItem(
                      prefixValue: Icons.book,
                      label: 'SS 2B',
                      suffixIcon: Icons.arrow_right_alt,
                    ),
                  ],
                ),

                SizedBox(height: AppSpacing.huge),

                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        icon: Icons.edit,
                        text: 'Edit',
                        onPressed: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.editTeacher,
                            arguments: teacher,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: AppSpacing.md),

                    Expanded(
                      child: AppButton(
                        isLoading: provider.isDeleting,
                        backgroundColor: AppColors.error,
                        text: 'Delete',
                        onPressed: () async {
                          await showDialog(
                            context: context,
                            builder: (ctx) {
                              return DeleteDialog(
                                studentName: 'this teacher',
                                onDelete: () async {
                                  Navigator.pop(context);

                                  final success = await provider.deleteTeacher(
                                    teacher.id!,
                                  );
                                  if (success) {
                                    if (!context.mounted) return;
                                    await showDialog(
                                      context: context,
                                      builder: (ctx) {
                                        return AppSuccessDialog(
                                          title: 'Delete teacher',
                                          message:
                                              'Teacher deleted successfully',
                                        );
                                      },
                                    );
                                    if (!context.mounted) return;

                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  }
                                },
                                title: 'Delete Teacher',
                              );
                            },
                          );
                        },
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
