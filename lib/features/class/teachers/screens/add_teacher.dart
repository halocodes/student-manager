import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/features/class/teachers/models/teacher.dart';
import 'package:student_manager/features/class/teachers/state/teacher_provider.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_image_picker_avatar.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class AddTeacher extends StatefulWidget {
  const AddTeacher({super.key});

  @override
  State<AddTeacher> createState() => _AddTeacherState();
}

class _AddTeacherState extends State<AddTeacher> {
  File? selectedImage;

  void _pickImage() async {
    final imagePicker = ImagePicker();

    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        selectedImage = File(pickedImage.path);
      });
    }
  }

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final experienceController = TextEditingController();
  final subjectController = TextEditingController();
  final yearsOfExperienceController = TextEditingController();

  String? selectedSubject;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    experienceController.dispose();
    subjectController.dispose();
    yearsOfExperienceController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TeacherProvider>();
    final readState = context.read<TeacherProvider>();

    final subjects = [
      'Mathematics',
      'English',
      'Physics',
      'Chemistry',
      'Biology',
      'Economics',
      'Government',
      'Geography',
      'Computer Science',
      'Civic Education',
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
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
                          child: Text(
                            'Add Teacher',
                            style: AppTextStyle.headline3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),

                  Center(
                    child: AppImagePickerAvatar(
                      onTap: _pickImage,
                      image: selectedImage != null
                          ? FileImage(selectedImage!)
                          : null,
                    ),
                  ),

                  SizedBox(height: 30),

                  AppTextField(
                    controller: nameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Full name is required';
                      }

                      if (value.trim().length < 2) {
                        return 'Enter a valid full name';
                      }

                      return null;
                    },
                    labelText: 'Full Name',
                    hintText: 'Enter full name',
                  ),

                  SizedBox(height: 20),

                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email is required';
                      }

                      final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Enter a valid email address';
                      }

                      return null;
                    },
                    labelText: 'Email',
                    hintText: 'Enter your email',
                  ),

                  SizedBox(height: 20),

                  AppTextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Phone number is required';
                      }

                      if (value.trim().length < 11) {
                        return 'Enter a valid phone number';
                      }

                      return null;
                    },
                    labelText: 'Phone Number',
                    hintText: 'Enter your phone number',
                  ),

                  SizedBox(height: 20),

                  AppDropdown(
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a teacher';
                      }

                      return null;
                    },
                    items: [
                      ...subjects.map((subject) {
                        return DropdownMenuItem(
                          value: subject,
                          child: Text(subject),
                        );
                      }),
                    ],
                    onChanged: (value) {
                      selectedSubject = value;
                    },
                    labelText: 'Subject',
                    hintText: 'Select subject',
                  ),

                  SizedBox(height: 20),

                  AppTextField(
                    controller: yearsOfExperienceController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Years of experience is required';
                      }

                      final years = int.tryParse(value);

                      if (years == null) {
                        return 'Enter a valid number';
                      }

                      if (years < 0) {
                        return 'Years cannot be negative';
                      }

                      return null;
                    },
                    labelText: 'Years of Experience',
                    hintText: 'Enter years of experience',
                  ),

                  SizedBox(height: 25),

                  AppButton(
                    isLoading: provider.isCreating,
                    text: 'Save Teacher',
                    onPressed: () async {
                      final teacher = Teacher(
                        name: nameController.text.trim(),
                        email: emailController.text.trim(),
                        phoneNumber: phoneController.text.trim(),
                        subject: selectedSubject!.trim(),
                        yearsOfExperience: int.parse(
                          yearsOfExperienceController.text.trim(),
                        ),
                        imageUrl: selectedImage?.path,
                      );

                      if (_formKey.currentState!.validate()) {
                        final success = await readState.createTeacher(teacher);
                        if (!context.mounted) {
                          return;
                        }

                        if (success) {
                          if (!context.mounted) {
                            return;
                          }
                          await showDialog(
                            context: context,
                            builder: (ctx) {
                              return AppSuccessDialog(
                                title: 'Add Teacher',
                                message: 'Teacher has been added successfully',
                              );
                            },
                          );
                          if (!context.mounted) {
                            return;
                          }
                          Navigator.pop(context);
                        } else {
                          ScaffoldMessenger.of(context).clearSnackBars();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: AppColors.error,
                              content: Text(provider.error!),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
