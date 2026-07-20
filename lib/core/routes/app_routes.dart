import 'package:flutter/material.dart';
import 'package:student_manager/features/auth/screens/login.dart';
import 'package:student_manager/features/auth/screens/register.dart';
import 'package:student_manager/features/class/classes/screens/add_class.dart';
import 'package:student_manager/features/class/classes/screens/class_details.dart';
import 'package:student_manager/features/class/classes/screens/classes.dart';
import 'package:student_manager/features/class/classes/screens/edit_class.dart';
import 'package:student_manager/features/class/teachers/screens/add_teacher.dart';
import 'package:student_manager/features/class/teachers/screens/edit_teacher.dart';
import 'package:student_manager/features/class/teachers/screens/teacher_details.dart';
import 'package:student_manager/features/class/teachers/screens/teachers.dart';
import 'package:student_manager/features/dashboard/dashboard_screen.dart';
import 'package:student_manager/features/profile/profile_screen.dart';
import 'package:student_manager/features/settings/setting_screen.dart';
import 'package:student_manager/features/splash/splash_screen.dart';
import 'package:student_manager/features/class/students/screens/add_student.dart';
import 'package:student_manager/features/class/students/screens/edit_student.dart';
import 'package:student_manager/features/class/students/screens/student_details_screen.dart';
import 'package:student_manager/features/class/students/screens/students_screen.dart';
import 'package:student_manager/features/wrapper/wrapper.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';

  static const login = '/login';

  static const register = '/register';

  static const dashboard = '/dashboard';

  static const students = '/students';

  static const addStudent = '/add-student';

  static const studentDetails = '/student-details';

  static const editStudent = '/edit-student';

  static const profile = '/profile';

  static const settings = '/settings';

  static const wrapper = '/wrapper';

  static const classes = '/classes';

  static const addClass = '/add-class';

  static const editClass = '/edit-class';

  static const classDetails = '/class-details';

  static const teachers = '/teachers';

  static const addTeacher = '/add-teacher';

  static const editTeacher = '/edit-teacher';

  static const teacherDetails = '/teacher-details';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),

    login: (_) => const Login(),

    register: (_) => const Register(),

    dashboard: (_) => const DashboardScreen(),

    students: (_) => const StudentsScreen(),

    addStudent: (_) => const AddStudentScreen(),

    studentDetails: (_) => const StudentDetailsScreen(),

    editStudent: (_) => const EditStudentScreen(),

    profile: (_) => const ProfileScreen(),

    settings: (_) => const SettingScreen(),

    wrapper: (_) => const Wrapper(),

    classes: (_) => const Classes(),

    addClass: (_) => const AddClass(),

    editClass: (_) => const EditClass(),

    classDetails: (_) => const ClassDetails(),

    teachers: (_) => const Teachers(),

    addTeacher: (_) => const AddTeacher(),

    editTeacher: (_) => const EditTeacher(),

    teacherDetails: (_) => const TeacherDetails(),
  };
}
