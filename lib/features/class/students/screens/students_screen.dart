import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/features/class/students/state/student_provider.dart';
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_text_field.dart';
import 'package:student_manager/widgets/is_loading_more.dart';
import 'package:student_manager/widgets/student_tile.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final provider = context.read<StudentProvider>();

      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !provider.isLoadingMore &&
          !provider.isLoading &&
          provider.hasMore) {
        provider.fetchStudents();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();

    return Scaffold(
      body: LiquidPullToRefresh(
        onRefresh: () => provider.fetchStudents(refresh: true),
        color: context.color.primary,
        backgroundColor: Colors.white,
        height: 100,
        springAnimationDurationInMilliseconds: 500,
        showChildOpacityTransition: true,
        child: SafeArea(
          child: Padding(
            padding: AppPadding.page,

            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Row(children: [AppBackButton()]),
                SizedBox(height: 20),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: AppTextField(
                        prefixIcon: Icons.search,
                        hintText: 'Search Students...',
                        onChanged: provider.searchStudent,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed('/add-student');
                      },
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: context.theme.primaryColor,
                          borderRadius: BorderRadius.circular(200),
                        ),
                        child: Icon(Icons.add, color: context.color.surface),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.md),

                _buildContent(provider, context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(StudentProvider provider, BuildContext context) {
    if (provider.isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 100),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.error != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 100),
        child: Center(
          child: Text(provider.error!, textAlign: TextAlign.center),
        ),
      );
    }

    if (provider.filteredStudents.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 100),
        child: Center(child: Text('No students found')),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount:
          provider.filteredStudents.length + (provider.isLoadingMore ? 1 : 0),
      itemBuilder: (ctx, index) {
        if (index == provider.filteredStudents.length) {
          return const AppLoadingMore();
        }
        final student = provider.filteredStudents[index];

        return StudentTile(
          name: student.name,
          // studentId: student.id!,
          grade: student.grade,
          image: student.imageUrl != null
              ? AssetImage(student.imageUrl!)
              : null,
          onTap: () {
            Navigator.of(
              context,
            ).pushNamed('/student-details', arguments: student);
          },
          child: student.imageUrl == null
              ? const Icon(Icons.person, size: 40)
              : null,
        );
      },
    );
  }
}
