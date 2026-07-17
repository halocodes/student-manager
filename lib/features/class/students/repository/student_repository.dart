import 'package:student_manager/features/class/students/models/student.dart';
import 'package:student_manager/features/class/students/services/student_services.dart';

class StudentRepository {
  final StudentServices _service = StudentServices();

  Future<List<Student>> getStudents({required int page, required int limit}){
    return _service.getStudents(page: page, limit: limit);
  }

    Future<List<Student>> getAllStudents(){
    return _service.getAllStudents();
  }

  Future<Student> createStudent(Student student){
    return _service.createStudent(student);
  }

  Future<void> deleteStudent (String id){
    return _service.deleteStudent(id);
  }

  Future<void> updateStudent (Student student){
    return _service.updateStudent(student);
  }
}