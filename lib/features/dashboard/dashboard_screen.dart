import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/core/routes/app_routes.dart';
import 'package:student_manager/features/class/students/state/student_provider.dart';
import 'package:student_manager/widgets/app_card.dart';
import 'package:student_manager/widgets/student_tile.dart';
import 'package:student_manager/widgets/student_tile_shimmer.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {


@override
  @override
  void initState() {
    super.initState();


    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<StudentProvider>().fetchStudents(refresh: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.page,
          child: LiquidPullToRefresh(
            onRefresh: () => provider.fetchStudents(refresh: true),
            color: context.color.primary,
            backgroundColor: Colors.white,
            height: 80,
            springAnimationDurationInMilliseconds: 300,
            showChildOpacityTransition: true,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Text(
                  'Hello, Welcome Back 👋',
                  style: AppTextStyle.headline1,
                ),

                const SizedBox(height: 4),

                Text(
                  "Here's what's happening",
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    AppCard(
                      icon: Icons.people,
                      title: 'Students',
                      value: provider.allStudents.length.toString(),
                      onTap: () =>  Navigator.of(context).pushNamed('/students')
                    ),
                     AppCard(
                      icon: Icons.class_,
                      title: 'Classes',
                      value: '12',
                      onTap: (){
                        Navigator.pushNamed(context, '/classes');
                      },
                    ),
                    const AppCard(
                      icon: Icons.person_add,
                      title: 'Teachers',
                      value: '18',
                    ),
                    const AppCard(
                      icon: Icons.bar_chart,
                      title: 'Reports',
                      value: '35',
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.xl),

                Row(
                  children: [
                    Text(
                      'Recent Students',
                      style: AppTextStyle.headline3,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.students,
                        );
                      },
                      child: Text(
                        'View All',
                        style: AppTextStyle.button.copyWith(
                          color: context.color.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.md),

                _buildContent(provider),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(StudentProvider provider) {
    // Loading
    if (provider.isLoading) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 4,
        separatorBuilder: (_, _) =>
            const SizedBox(height: AppSpacing.md),
        itemBuilder: (_, _) => const StudentTileShimmer(),
      );
    }

    // Error
    if (provider.error != null) {
      return SizedBox(
        height: 250,
        child: Center(
          child: Text(
            provider.error!,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // Empty
    if (provider.students.isEmpty) {
      return const SizedBox(
        height: 250,
        child: Center(
          child: Text('No Students Found'),
        ),
      );
    }

    // Student List
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.students.length > 3
          ? 3
          : provider.students.length,
      itemBuilder: (context, index) {
        final student = provider.allStudents[index];

        return StudentTile(
          name: student.name,
          // studentId: student.id.toString(),
          grade: student.grade,
          image: student.imageUrl != null
              ? AssetImage(student.imageUrl!)
              : null,
          child: student.imageUrl == null
              ? const Icon(Icons.person, size: 40)
              : null,
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.studentDetails,
              arguments: student,
            );
          },
        );
      },
    );
  }
}