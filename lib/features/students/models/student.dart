import 'package:student_manager/core/utils/formatters.dart';

class Student {
  //fields
  final String name;
  final String email;
  final String address;
  final String grade;
  final String gaurdianName;
  final String? imageUrl;
  final String phone;
  final String dateOfBirth;
  final String joinedDate;
  final String? id;

//constructor
  Student({required this.name, required this.email, required this.address, required this.joinedDate, required this.gaurdianName, this.imageUrl, required this.phone, required this.dateOfBirth, required this.grade, this.id});

 //from json
factory Student.fromJson(Map<String, dynamic> json){
  return Student(name: json['name'], grade: Formatters.formatGrade(json['grade']), email: json['email'],address: json['address'], joinedDate: json['joinedDate'], gaurdianName: json['gaurdianName'], phone: json['phone'], dateOfBirth: json['dateOfBirth'], imageUrl: json['imageUrl'], id: json['id']);
}


//to json

Map<String, dynamic> toJson(){
  return {
    'name': name,
    'email': email,
    'address': address,
    'phone': phone,
    'imageUrl': imageUrl,
    'dateOfBirth': dateOfBirth,
    'id': id,
    'grade': grade,
    'joinedDate': joinedDate,
    'gaurdianName': gaurdianName

  };
}


//copy with

Student copyWith({
  String? name,
   String? email,
   String? grade,
   String? address,
   String? imageUrl,
   String? phone,
   String? dateOfBirth,
   String? gaurdianName,
   String? joinedDate,
   String? id
}){
 return Student(
  id: id ?? this.id,
  name: name ?? this.name,
  email: email ?? this.email,
  address: address ?? this.address,
  gaurdianName: gaurdianName ?? this.gaurdianName,
  joinedDate: joinedDate ?? this.joinedDate,
  phone: phone ?? this.phone,
  dateOfBirth: dateOfBirth ?? this.dateOfBirth,
  grade: grade ?? this.grade,
  imageUrl: imageUrl ?? this.imageUrl,
);
}


final Map<String, dynamic> data = {
  'wed': 1,
};



}
