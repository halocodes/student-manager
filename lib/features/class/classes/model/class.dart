
class SchoolClass {
  final String? id;
  final String className;
  final String section;
  final int capacity;
  final int studentCount;

  final String teacherId;
  final String teacherName;
  final String? teacherImageUrl;

   SchoolClass({
    this.id, required this.className, required this.section, required this.capacity, required this.studentCount, required this.teacherId, required this.teacherName, this.teacherImageUrl});

  factory SchoolClass.fromJson(Map<String, dynamic> json){
    return SchoolClass(
      id: json['id'],
      className: json['className'], section: json['section'], capacity: json['capacity'], studentCount: json['studentCount'], teacherId: json['teacherId'], teacherName: json['teacherName'], teacherImageUrl: json['teacherImageUrl'],);
  }

 Map<String, dynamic> toJson () {
  return {
    'id': id,
    'className': className,
    'section': section,
    'capacity': capacity,
    'studentCount': studentCount,
    'teacherName': teacherName,
    'teacherId' : teacherId,
    'teacherImageUrl': teacherImageUrl,
  };
 }


 SchoolClass copyWith({
   String? id,
   String? className,
   String? section,
   int? capacity,
   int? studentCount,
   String? teacherId,
   String? teacherName,
   String? teacherImageUrl,
 }){
  return SchoolClass(className: className ?? this.className, section: section ?? this.section, capacity: capacity ?? this.capacity,  
  studentCount: studentCount ?? this.studentCount, teacherId: teacherId ?? this.teacherId, teacherName: teacherName ?? this.teacherName,);
 }

}