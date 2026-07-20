class Teacher {
  final String? id;
  final String name;
  final String email;
  final String phoneNumber;
  final String subject;
  final int yearsOfExperience;
  final String? imageUrl;

  Teacher({
    this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.subject,
    required this.yearsOfExperience,
    required this.imageUrl,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      subject: json['subject'],
      yearsOfExperience: json['yearsOfExperience'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'subject': subject,
      'yearsOfExperience': yearsOfExperience,
      'imageUrl': imageUrl,
    };
  }

  Teacher copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? subject,
    int? yearsOfExperience,
    String? imageUrl,
  }) {
    return Teacher(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      subject: subject ?? this.subject,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      imageUrl: imageUrl ?? imageUrl,
    );
  }
}
