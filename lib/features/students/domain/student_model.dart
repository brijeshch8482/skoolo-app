class Student {
  final int id;
  final String admissionNumber;
  final String firstName;
  final String lastName;
  final String gender;
  final String className;
  final String sectionName;
  final String academicYear;

  // 🔥 Dashboard requirement
  final String? profilePhotoUrl;

  Student({
    required this.id,
    required this.admissionNumber,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.className,
    required this.sectionName,
    required this.academicYear,
    this.profilePhotoUrl,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      admissionNumber: json['admission_number'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      gender: json['gender'],
      className: json['class_name'],
      sectionName: json['section_name'],
      academicYear: json['academic_year'],
      profilePhotoUrl: json['profile_photo_url'], // 👈 NEW
    );
  }
}
