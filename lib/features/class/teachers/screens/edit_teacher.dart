import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/features/class/teachers/models/teacher.dart';
import 'package:student_manager/features/class/teachers/state/teacher_provider.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_image_picker_avatar.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class EditTeacher extends StatefulWidget {
  const EditTeacher({super.key});

  @override
  State<EditTeacher> createState() => _EditTeacherState();
}

class _EditTeacherState extends State<EditTeacher> {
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

  bool _isInitialized = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final yearsOfExperienceController = TextEditingController();

  String? selectedSubject;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    yearsOfExperienceController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_isInitialized) return;

    final teacher = ModalRoute.of(context)!.settings.arguments as Teacher;

    nameController.text = teacher.name;
    emailController.text = teacher.email;
    phoneController.text = teacher.phoneNumber;
    yearsOfExperienceController.text = teacher.yearsOfExperience.toString();
    selectedSubject = teacher.subject;
    selectedImage = teacher.imageUrl != null ? File(teacher.imageUrl!) : null;

    _isInitialized = true;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final teacher = ModalRoute.of(context)!.settings.arguments as Teacher;
    final provider = context.read<TeacherProvider>();
    final watchState = context.watch<TeacherProvider>();

    final List<DropdownMenuItem> items = [
      DropdownMenuItem(value: 'Mathematics', child: Text('Mathematics')),
      DropdownMenuItem(value: 'English', child: Text('English')),
      DropdownMenuItem(value: 'Physics', child: Text('Physics')),
      DropdownMenuItem(value: 'Chemistry', child: Text('Chemistry')),
      DropdownMenuItem(value: 'Biology', child: Text('Biology')),
      DropdownMenuItem(value: 'Economics', child: Text('Economics')),
      DropdownMenuItem(value: 'Government', child: Text('Government')),
      DropdownMenuItem(value: 'Geography', child: Text('Geography')),
      DropdownMenuItem(
        value: 'Computer Science',
        child: Text('Computer Science'),
      ),
      DropdownMenuItem(
        value: 'Civic Education',
        child: Text('Civic Education'),
      ),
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
                    value: selectedSubject,
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a teacher';
                      }

                      return null;
                    },
                    items: items,
                    onChanged: (value) {
                      setState(() {
                        selectedSubject = value;
                      });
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

                  SizedBox(height: 20),

                  SizedBox(height: 45),

                  AppButton(
                    isLoading: watchState.isUpdating,
                    text: 'Update Class',
                    onPressed: () async {
                      final updateTeacher = Teacher(
                        id: teacher.id,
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
                        final success = await provider.updateTeacher(
                          updateTeacher,
                        );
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
                                title: 'Update Teacher',
                                message:
                                    'Teacher has been updated successfully',
                              );
                            },
                          );
                          if (!context.mounted) {
                            return;
                          }
                          Navigator.pop(context);
                          Navigator.pop(context);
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
