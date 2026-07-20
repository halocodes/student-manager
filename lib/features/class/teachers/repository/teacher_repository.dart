import 'package:student_manager/features/class/teachers/models/teacher.dart';
import 'package:student_manager/features/class/teachers/services/teacher_services.dart';

class TeacherRepository {
  final _services = TeacherServices();

  Future<List<Teacher>> getTeachers({required int limit, required int page}) {
    return _services.getTeachers(limit: limit, page: page);
  }

  Future<Teacher> createTeacher(Teacher teacher) {
    return _services.createTeacher(teacher);
  }

  Future<void> updateTeacher(Teacher teacher) {
    return _services.updateTeacher(teacher);
  }

  Future<void> deleteTeacher(String id) {
    return _services.deleteTeacher(id);
  }
}
