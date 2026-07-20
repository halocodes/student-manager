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
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_drop_down.dart';
import 'package:student_manager/widgets/app_success_dialog.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class EditStudentScreen extends StatefulWidget {
  const EditStudentScreen({super.key});

  @override
  State<EditStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<EditStudentScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController dobController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController gaurdianNameController = TextEditingController();
  TextEditingController dateJoinedController = TextEditingController();

  String? selectedClass;

  bool _initialized = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    gaurdianNameController.dispose();
    dobController.dispose();
    dateJoinedController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      final student = ModalRoute.of(context)!.settings.arguments as Student;

      nameController.text = student.name;
      emailController.text = student.email;
      phoneNumberController.text = student.phone;
      addressController.text = student.address;
      gaurdianNameController.text = student.gaurdianName;
      dobController.text = student.dateOfBirth;
      dateJoinedController.text = student.joinedDate;
      selectedClass = student.grade;
      defaultImage = student.imageUrl;

      _initialized = true;
    }
  }

  void _pickDobDate() async {
    final result = await showDatePicker(
      context: context,
      firstDate: DateTime(2002, 06, 01),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (result != null) {
      dobController.text = '${result.year} / ${result.month} / ${result.day}';
    }
  }

  void _pickDate() async {
    final result = await showDatePicker(
      context: context,
      firstDate: DateTime(2002, 06, 01),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (result != null) {
      dateJoinedController.text =
          '${result.year} / ${result.month} / ${result.day}';
    }
  }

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

  String? defaultImage;
  File? selectedImage;

  List<DropdownMenuItem> items = [
    DropdownMenuItem(value: 'Grade 7', child: Text('Grade 7')),
    DropdownMenuItem(value: 'Grade 8', child: Text('Grade 8')),
    DropdownMenuItem(value: 'Grade 9', child: Text('Grade 9')),
    DropdownMenuItem(value: 'Grade 10', child: Text('Grade 10')),
    DropdownMenuItem(value: 'Grade 11', child: Text('Grade 11')),
    DropdownMenuItem(value: 'Grade 12', child: Text('Grade 12')),
  ];

  @override
  Widget build(BuildContext context) {
    final student = ModalRoute.of(context)!.settings.arguments as Student;

    final provider = context.watch<StudentProvider>();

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
                  Row(children: [AppBackButton()]),
                  Align(
                    alignment: AlignmentGeometry.center,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: selectedImage != null
                              ? FileImage(selectedImage!)
                              : defaultImage != null
                              ? AssetImage(defaultImage!)
                              : null,
                          child: selectedImage == null && defaultImage == null
                              ? Icon(Icons.person, size: 100)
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
                              borderRadius: BorderRadius.circular(AppRadius.md),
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
                    labelText: 'Enter full name',
                    controller: nameController,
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
                    labelText: 'Enter email',
                    controller: emailController,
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
                    labelText: 'Phone number',
                    controller: phoneNumberController,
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
                    labelText: 'address',
                    controller: addressController,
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
                    labelText: 'Guardian Name',
                    controller: gaurdianNameController,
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
                    labelText: 'Date of Birth',
                    suffixIcon: IconButton(
                      onPressed: _pickDobDate,
                      icon: Icon(Icons.date_range),
                    ),
                    controller: dobController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please select date of birth';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppTextField(
                    labelText: 'Date Joined',
                    suffixIcon: IconButton(
                      onPressed: _pickDate,
                      icon: Icon(Icons.date_range),
                    ),
                    controller: dateJoinedController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please select date joined';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  AppDropdown(
                    items: items,
                    onChanged: (value) {
                      setState(() {
                        selectedClass = value;
                      });
                    },
                    labelText: 'Select class',
                    value: selectedClass,
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a class';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),
                  AppButton(
                    isLoading: provider.isUpdating,
                    text: 'Update Student',
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final updatedStudent = student.copyWith(
                          name: nameController.text.trim(),
                          email: emailController.text.trim(),
                          phone: phoneNumberController.text.trim(),
                          address: addressController.text.trim(),
                          gaurdianName: gaurdianNameController.text.trim(),
                          dateOfBirth: dobController.text,
                          joinedDate: dateJoinedController.text,
                          grade: selectedClass!,
                          imageUrl: selectedImage?.path,
                        );
                        final success = await provider.updateStudent(
                          updatedStudent,
                        );

                        if (success) {
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          Navigator.pop(context);

                          showDialog(
                            context: context,
                            builder: (ctx) {
                              return AppSuccessDialog(
                                title: 'Student Updated',
                                message:
                                    'Student information updated successfully',
                              );
                            },
                          );
                        } else {
                          if (!context.mounted) return;
                          final messenger = ScaffoldMessenger.of(context);
                          messenger.hideCurrentSnackBar();
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                provider.error ?? 'Something went wrong',
                              ),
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
