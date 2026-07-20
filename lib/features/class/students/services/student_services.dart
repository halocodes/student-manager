import 'package:dio/dio.dart';
import 'package:student_manager/core/services/api_client.dart';
import 'package:student_manager/features/class/students/models/student.dart';

class StudentServices {
  final Dio _dio = ApiClient.dio;

  Future<List<Student>> getAllStudents() async {
    final response = await _dio.get('/students');
    final List data = response.data;

    return data.map((student) {
      return Student.fromJson(student);
    }).toList();
  }

  //get students
  Future<List<Student>> getStudents({
    required int page,
    required int limit,
  }) async {
    final response = await _dio.get(
      '/students',
      queryParameters: {'page': page, 'limit': limit},
    );
    final List data = response.data;

    return data.map((student) {
      return Student.fromJson(student);
    }).toList();
  }

  //post new student
  Future<Student> createStudent(Student student) async {
    final response = await _dio.post('/students', data: student.toJson());

    return Student.fromJson(response.data);
  }

  // delete student
  Future<void> deleteStudent(String id) async {
    await _dio.delete('/students/$id');
  }

  // update student
  Future<Student> updateStudent(Student student) async {
    final response = await _dio.put(
      '/students/${student.id}',
      data: student.toJson(),
    );

    return Student.fromJson(response.data);
  }
}
