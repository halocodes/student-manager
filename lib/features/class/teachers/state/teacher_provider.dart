import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:student_manager/core/utils/error_handler.dart';
import 'package:student_manager/features/class/teachers/models/teacher.dart';
import 'package:student_manager/features/class/teachers/repository/teacher_repository.dart';

class TeacherProvider extends ChangeNotifier {
  List<Teacher> teachers = [];
  List<Teacher> filteredTeacher = [];

  TextEditingController searchController = TextEditingController();

  final _repository = TeacherRepository();

  bool isLoading = false;
  bool isUpdating = false;
  bool isCreating = false;
  bool isDeleting = false;

  String? error;

  int currentPage = 1;
  int pageSize = 10;
  bool hasMore = true;

  //get students

  Future<void> getTeachers({bool refresh = false}) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      if (!hasMore && !refresh) return;

      final fetchedTeachers = await _repository.getTeachers(
        page: currentPage,
        limit: pageSize,
      );

      if (refresh) {
        currentPage = 1;
        hasMore = true;
        teachers.clear();
      }

      if (fetchedTeachers.length < pageSize) {
        hasMore = false;
      } else {
        currentPage++;
      }
      filteredTeacher = teachers;

      teachers.addAll(fetchedTeachers);

      notifyListeners();
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      notifyListeners();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createTeacher(Teacher teacher) async {
    try {
      isCreating = true;
      error = null;
      notifyListeners();
      await _repository.createTeacher(teacher);
      await getTeachers();
      return true;
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      notifyListeners();
      return false;
    } finally {
      isCreating = false;
      notifyListeners();
    }
  }

  //update teacher

  Future<bool> updateTeacher(Teacher teacher) async {
    try {
      isUpdating = true;
      error = null;
      notifyListeners();
      await _repository.updateTeacher(teacher);
      await getTeachers();
      return true;
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      notifyListeners();
      return false;
    } finally {
      isUpdating = false;
      notifyListeners();
    }
  }

  //delete teacher

  Future<bool> deleteTeacher(String id) async {
    try {
      isDeleting = true;
      error = null;
      notifyListeners();
      await _repository.deleteTeacher(id);
      await getTeachers();
      return true;
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      notifyListeners();
      return false;
    } finally {
      isDeleting = false;
    }
  }

  //search teachers
  void searchTeacher(String value) {
    if (value.isEmpty) {
      filteredTeacher = List.from(teachers);
    } else {
      filteredTeacher = teachers.where((teacher) {
        return teacher.name.toLowerCase().contains(value.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
}
