import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/border_radius.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/features/class/students/models/student.dart';
import 'package:student_manager/features/class/students/state/student_provider.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController guardianController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController dJController = TextEditingController();

  String? selectedGrade;

  void _pickDobDate() async {
    final result = await showDatePicker(
      context: context,
      firstDate: DateTime(2002, 06, 01),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (result != null) {
      dobController.text =
          '${result.year} / ${result.month} / ${result.day}';
    }
  }

  void _pickDjDate() async {
    final result = await showDatePicker(
      context: context,
      firstDate: DateTime(2002, 06, 01),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (result != null) {
      dJController.text =
          '${result.year} / ${result.month} / ${result.day}';
    }
  }

  File? selectedImage;

  void _pickImage() async {
    final imagePicker = ImagePicker();
    final pickedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        selectedImage = File(pickedImage.path);
      });
    }
  }

  final List<DropdownMenuItem<String>> items = [
    const DropdownMenuItem(
      value: 'Grade 7',
      child: Text('Grade 7'),
    ),
    const DropdownMenuItem(
      value: 'Grade 8',
      child: Text('Grade 8'),
    ),
    const DropdownMenuItem(
      value: 'Grade 9',
      child: Text('Grade 9'),
    ),
    const DropdownMenuItem(
      value: 'Grade 10',
      child: Text('Grade 10'),
    ),
    const DropdownMenuItem(
      value: 'Grade 11',
      child: Text('Grade 11'),
    ),
    const DropdownMenuItem(
      value: 'Grade 12',
      child: Text('Grade 12'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final watchProvider = context.watch<StudentProvider>();
    final readProvider = context.read<StudentProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.page,
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: selectedImage != null
                              ? FileImage(selectedImage!)
                              : null,
                          child: selectedImage == null
                              ? const Icon(Icons.person, size: 100)
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            height: AppSpacing.huge,
                            width: AppSpacing.huge,
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: AppColors.surface,
                              ),
                              color: context.color.primary,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.md),
                            ),
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Icon(
                                Icons.camera,
                                color: context.color.surface,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.huge),

                  AppTextField(
                    controller: fullNameController,
                    labelText: 'Full Name',
                    hintText: 'Enter full name',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Full name is required';
                      }

                      if (value.trim().length < 3) {
                        return 'Name must be at least 3 characters';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    labelText: 'Email',
                    hintText: 'Enter email',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email is required';
                      }

                      final emailRegex = RegExp(
                        r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Enter a valid email address';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    labelText: 'Phone Number',
                    hintText: 'Enter phone number',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Phone number is required';
                      }

                      final phone = value.trim();

                      if (!RegExp(r'^\d+$').hasMatch(phone)) {
                        return 'Phone number must contain only digits';
                      }

                      if (phone.length < 10 || phone.length > 15) {
                        return 'Enter a valid phone number';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: addressController,
                    labelText: 'Address',
                    hintText: 'Enter your address',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Address is required';
                      }

                      if (value.trim().length < 5) {
                        return 'Enter a valid address';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: guardianController,
                    labelText: 'Guardian Name',
                    hintText: 'Enter your guardian name',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Guardian name is required';
                      }

                      if (value.trim().length < 3) {
                        return 'Guardian name is too short';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: dobController,
                    readOnly: true,
                    labelText: 'Date Of Birth',
                    hintText: 'Choose your date of birth',
                    suffixIcon: IconButton(
                      onPressed: _pickDobDate,
                      icon: Icon(
                        Icons.date_range,
                        color: context.color.primary,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please select date of birth';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    controller: dJController,
                    readOnly: true,
                    labelText: 'Date Joined',
                    hintText: 'Date Joined',
                    suffixIcon: IconButton(
                      onPressed: _pickDjDate,
                      icon: Icon(
                        Icons.date_range,
                        color: context.color.primary,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please select date joined';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppDropdown(
                    value: selectedGrade,
                    items: items,
                    labelText: 'Select grade',
                    hintText: 'Select grade',
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a class';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        selectedGrade = value;
                      });
                    },
                    
                  ),

                  SizedBox(height: AppSpacing.huge),

                  AppButton(
                    isLoading: watchProvider.isCreating,
                    text: watchProvider.isCreating ? 'Saving...' : 'Save Student',
                    onPressed: () async{
                      if (_formKey.currentState!.validate()) {
                      final student = Student(
                        name: fullNameController.text.trim(),
                        email: emailController.text.trim(),
                        address: addressController.text.trim(),
                        phone: phoneController.text.trim(),
                        joinedDate: dJController.text.trim(),
                        gaurdianName: guardianController.text.trim(),
                        dateOfBirth: dobController.text.trim(),
                        grade: selectedGrade!,
                        imageUrl: selectedImage?.path,
                      );
                   final success = await readProvider.createStudent(student);
                      if (success) {
                        if (!context.mounted)return;
                           Navigator.pop(context);
                           showDialog(context: context, builder: (ctx){
                      return AppSuccessDialog(title: 'Student Added', message: 'Student has been added successfully');
                           });
                           
                        }else{
                        if (!context.mounted) return;

                          final messenger = ScaffoldMessenger.of(context);
                          messenger.hideCurrentMaterialBanner();
                          messenger.showSnackBar(SnackBar(content: Text(watchProvider.error!)));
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