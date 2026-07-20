import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class AddClass extends StatefulWidget {
  const AddClass({super.key});

  @override
  State<AddClass> createState() => _AddClassState();
}

class _AddClassState extends State<AddClass> {
  final classNameController = TextEditingController();
  final sectionController = TextEditingController();
  final capacityController = TextEditingController();

  @override
  void dispose() {
    classNameController.dispose();
    sectionController.dispose();
    capacityController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    List myList = ['A', 'B', 'C'];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back),
                    ),

                    Expanded(
                      child: Center(
                        child: Text('Add Class', style: AppTextStyle.headline3),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),
                AppTextField(
                  controller: classNameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Class name is required';
                    }

                    if (value.trim().length < 2) {
                      return 'Class name is too short';
                    }

                    return null;
                  },
                  labelText: 'Class Name',
                  hintText: 'Enter class name',
                ),

                SizedBox(height: 30),

                AppTextField(
                  controller: sectionController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Section is required';
                    }

                    return null;
                  },
                  labelText: 'Section',
                  hintText: 'Enter section (e.g, A, B, Science)',
                ),

                SizedBox(height: 30),

                AppTextField(
                  controller: capacityController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Capacity is required';
                    }

                    final capacity = int.tryParse(value);

                    if (capacity == null) {
                      return 'Enter a valid number';
                    }

                    if (capacity <= 0) {
                      return 'Capacity must be greater than 0';
                    }

                    return null;
                  },
                  labelText: 'Capacity',
                  hintText: 'Enter capacity',
                ),

                SizedBox(height: 30),

                AppDropdown(
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a teacher';
                    }

                    return null;
                  },
                  items: [
                    ...myList.map((student) {
                      return DropdownMenuItem(
                        value: student,
                        child: Text(student),
                      );
                    }),
                  ],
                  onChanged: (_) {},
                  labelText: 'Assign Teacher',
                  hintText: 'Select teacher',
                ),

                Spacer(),

                AppButton(
                  text: 'Save Class',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
