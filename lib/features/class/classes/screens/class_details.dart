import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_dialog.dart';
import 'package:student_manager/widgets/class_header_card.dart';
import 'package:student_manager/widgets/class_info_card.dart';
import 'package:student_manager/widgets/student_tile.dart';

class ClassDetails extends StatelessWidget {
  const ClassDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(child: 
 
 Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20), 
          child: SingleChildScrollView (
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back)),
            
              Text('Class Details', style: AppTextStyle.headline3,),
            
              Icon(Icons.more_vert)
            ],),
            
            SizedBox(height: AppSpacing.lg,),
            SizedBox(height: AppSpacing.sm,),
            
            
            ClassHeaderCard(title: 'JSS 2A'),
            
            SizedBox(height: AppSpacing.lg,),
            
            ClassInfoCard(teacherName: 'Mrs Sarah', capacity: 20, students: 39, availableSeats: 12),
            
            SizedBox(height: AppSpacing.lg,),
            
            Text('Students in this class', style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16
            ),),
            
            SizedBox(height: AppSpacing.lg,),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 3 ,itemBuilder: (ctx, index){
                return   StudentTile(name: 'name', image: AssetImage('assets/logo.jpeg'),);
              }),
            
            
            SizedBox(height: AppSpacing.lg,),
            
            Row(children: [
              Expanded(child: AppButton(
                icon: Icons.edit,
                text: 'Edit Class', onPressed: (){
                  Navigator.pushNamed(context, '/edit-class');
                })
                ),
            SizedBox(width: AppSpacing.lg,),
            
               Expanded(child: AppButton(
                backgroundColor: context.color.error,
                text: 'Delete Class', onPressed: (){
                  showDialog(context: context, builder: (ctx){
                    return DeleteDialog(
                      title: 'Delete Class',
                      studentName: 'this class', onDelete: (){});
                  });
                }
                ))
            ],)
            
            ],),
          ),
        ),));
  }
}