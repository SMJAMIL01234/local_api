// lib/student_model.dart
class StudentModel {
  String? id;
  String? name;
  String? depermaent;
  String? cgpa;

  StudentModel(String student_id, String student_name, String departmentString, String student_cgpa) {
    id = student_id;
    name = student_name;
    depermaent = departmentString;
    cgpa = student_cgpa;
  }
}
