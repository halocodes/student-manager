import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/features/class/teachers/state/teacher_provider.dart';
import 'package:student_manager/theme/app_textstyle.dart';
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_floating_button.dart';
import 'package:student_manager/widgets/app_text_field.dart';
import 'package:student_manager/widgets/teacher_tile.dart';

class Teachers extends StatefulWidget {
  const Teachers({super.key});

  @override
  State<Teachers> createState() => _TeachersState();
}

class _TeachersState extends State<Teachers> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    final provider = context.read<TeacherProvider>();
    provider.getTeachers();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
              _scrollController.position.maxScrollExtent - 200 &&
          !provider.isLoading &&
          provider.hasMore) {
        provider.getTeachers();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TeacherProvider>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppBackButton(),
                  Icon(Icons.notifications_outlined, size: 30),
                ],
              ),

              SizedBox(height: AppSpacing.lg),

              Text('Teachers', style: AppTextStyle.headline1),

              Text(
                'Manage school teachers',
                style: AppTextStyle.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: AppSpacing.lg),

              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      onChanged: provider.searchTeacher,
                      prefixIcon: Icons.search,
                      hintText: 'Search teachers...',
                    ),
                  ),
                  SizedBox(width: AppSpacing.md),

                  AppFloatingActionButton(
                    onTap: () {
                      Navigator.pushNamed(context, '/add-teacher');
                    },
                  ),
                ],
              ),

              SizedBox(height: AppSpacing.lg),
              SizedBox(height: AppSpacing.sm),

              Expanded(
                child: LiquidPullToRefresh(
                  onRefresh: () async {
                    await provider.getTeachers(refresh: true);
                  },
                  color: context.color.primary,
                  backgroundColor: Colors.white,
                  height: 80,
                  springAnimationDurationInMilliseconds: 300,
                  showChildOpacityTransition: true,
                  child: _buildContent(provider),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(TeacherProvider provider) {
    if (provider.isLoading) {
      return ListView(
        shrinkWrap: true,
        physics: AlwaysScrollableScrollPhysics(),
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      );
    }

    if (provider.error != null) {
      return ListView(
        physics: AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Text(provider.error!),
            ),
          ),
        ],
      );
    }
    if (!provider.isLoading && provider.teachers.isEmpty) {
      return ListView(
        physics: AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Text(
                'No teachers found.\nTap the + button to add one.',
                style: AppTextStyle.bodyLarge,
              ),
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      controller: _scrollController,
      shrinkWrap: true,
      physics: AlwaysScrollableScrollPhysics(),
      itemCount: provider.filteredTeacher.length,
      itemBuilder: ((context, index) {
        final teacher = provider.filteredTeacher[index];
        return TeacherTile(
          onTap: () {
            Navigator.pushNamed(
              context,
              '/teacher-details',
              arguments: teacher,
            );
          },
          name: teacher.name,
          subject: teacher.subject,
          image: teacher.imageUrl != null
              ? AssetImage(teacher.imageUrl!)
              : null,
        );
      }),
    );
  }
}
