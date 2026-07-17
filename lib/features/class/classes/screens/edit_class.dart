import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class EditClass extends StatelessWidget {
  const EditClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: 
 
 Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
          Row(children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back)),

            Expanded(child: Center(
              child: Text('Edit Class', style: AppTextStyle.headline3,),
            ))
          ],),

          SizedBox(height: 30,),
          AppTextField(labelText: 'Enter class name',),

          SizedBox(height: 30,),


          AppTextField(labelText: 'Enter class name',),

          SizedBox(height: 30,),


          AppTextField(labelText: 'Enter class name',),

          SizedBox(height: 30,),


          AppDropdown(items: [], onChanged: (_){}, hintText: 'Select teacher',),



          Spacer(),

          AppButton(text: 'Update Class', onPressed: (){})

          ],),
        ),));
  }
}