import 'package:student_manager/core/services/api_client.dart';
import 'package:student_manager/features/class/teachers/models/teacher.dart';

class TeacherServices {
  final _dio = ApiClient.dio;

  //get teachers
  Future<List<Teacher>> getTeachers({
    required int limit,
    required int page,
  }) async {
    final response = await _dio.get(
      '/teachers',
      queryParameters: {'limit': limit, 'page': page},
    );
    List data = response.data;

    return data.map((teacher) {
      return Teacher.fromJson(teacher);
    }).toList();
  }

  //post teachers

  Future<Teacher> createTeacher(Teacher teacher) async {
    final response = await _dio.post('/teachers', data: teacher.toJson());
    print(response.data);

    return Teacher.fromJson(response.data);
  }

  //update teachers

  Future<void> updateTeacher(Teacher teacher) async {
    await _dio.put('/teachers/${teacher.id}', data: teacher.toJson());
  }

  //delete teachers

  Future<void> deleteTeacher(String id) async {
    await _dio.delete('teachers/$id');
  }
}
