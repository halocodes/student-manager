import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:student_manager/core/utils/error_handler.dart';
import 'package:student_manager/features/class/students/models/student.dart';
import 'package:student_manager/features/class/students/repository/student_repository.dart';

class StudentProvider extends ChangeNotifier {
  final StudentRepository _repository = StudentRepository();

  List<Student> allStudents = [];

  List<Student> students = [];
  List<Student> fetchedStudents = [];

  List<Student> filteredStudents = [];

  bool isLoading = false;
  bool isLoadingMore = false;

  bool isCreating = false;
  bool isUpdating = false;
  bool isDeleting = false;

  int currentPage = 1;
  int pageSize = 10;
  bool hasMore = true;

  String? error;

  //fetch all students
  Future<bool> fetchStudents({bool refresh = false}) async {
    final bool isFirstLoad = students.isEmpty;
    try {
      if (isFirstLoad) {
        isLoading = true;
      } else {
        isLoadingMore = true;
      }

      error = null;
      notifyListeners();

      if (refresh) {
        currentPage = 1;
        hasMore = true;
        students.clear();
      }

      if (!hasMore && !refresh) return false;

      fetchedStudents = await _repository.getStudents(
        page: currentPage,
        limit: pageSize,
      );

      allStudents = await _repository.getAllStudents();

      if (fetchedStudents.length < pageSize) {
        hasMore = false;
      } else {
        currentPage++;
      }
      students.addAll(fetchedStudents);

      filteredStudents = List.from(students);
      return true;
    } on DioException catch (e) {
      debugPrint(e.response?.statusCode.toString());
      debugPrint(e.response?.data.toString());
      error = ErrorHandler.errorMessages(e);
      return false;
    } finally {
      if (isFirstLoad) {
        isLoading = false;
      } else {
        isLoadingMore = false;
      }
      isLoading = false;
      notifyListeners();
    }
  }

  //create new student
  Future<bool> createStudent(Student student) async {
    error = null;
    isCreating = true;
    notifyListeners();
    try {
      final Student newStudent = await _repository.createStudent(student);
      students.add(newStudent);
      await fetchStudents(refresh: true);
      return true;
    } on DioException catch (e) {
      debugPrint(e.response?.statusCode.toString());
      debugPrint(e.response?.data.toString());
      error = ErrorHandler.errorMessages(e);
      return false;
    } finally {
      isCreating = false;
      notifyListeners();
    }
  }

  //delete student

  Future<bool> deleteStudent(String id) async {
    try {
      isDeleting = true;
      error = null;
      notifyListeners();
      await _repository.deleteStudent(id);
      await fetchStudents(refresh: true);
      return true;
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      debugPrint(e.response?.statusCode.toString());
      debugPrint(e.response?.data.toString());
      return false;
    } finally {
      isDeleting = false;
      notifyListeners();
    }
  }

  //update student
  Future<bool> updateStudent(Student student) async {
    try {
      isUpdating = true;
      error = null;
      notifyListeners();
      await _repository.updateStudent(student);
      await fetchStudents(refresh: true);

      return true;
    } on DioException catch (e) {
      error = ErrorHandler.errorMessages(e);
      debugPrint(e.response?.statusCode.toString());
      debugPrint(e.response?.data.toString());
      return false;
    } finally {
      isUpdating = false;
      notifyListeners();
    }
  }

  //filter students

  void searchStudent(String value) {
    if (value.isEmpty) {
      filteredStudents = List.from(students);
    } else {
      filteredStudents = students.where((student) {
        return student.name.toLowerCase().contains(value.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
}
