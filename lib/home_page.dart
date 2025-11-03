// lib/home_page.dart
import 'package:flutter/material.dart';
import 'student_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  List<StudentModel> studentList = [
    StudentModel('1', 'JAMIL', 'CSE', '3.80'),
    StudentModel('2', 'TAMIM', 'EEE', '3.60'),
    StudentModel('3', 'KADER', 'BBA', '3.90'),
  ];

  int nextId = 4;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController cgpaController = TextEditingController();

  void _showAddStudentDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Student"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: departmentController,
                decoration: const InputDecoration(labelText: 'Department'),
              ),
              TextField(
                controller: cgpaController,
                decoration: const InputDecoration(labelText: 'CGPA'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if(nameController.text.isNotEmpty && departmentController.text.isNotEmpty && cgpaController.text.isNotEmpty){
                  setState(() {
                    studentList.add(StudentModel(
                      nextId.toString(),
                      nameController.text,
                      departmentController.text,
                      cgpaController.text,
                    ));
                    nextId++;
                    nameController.clear();
                    departmentController.clear();
                    cgpaController.clear();
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void _deleteStudent(int index) {
    setState(() {
      studentList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student List"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: studentList.length,
        itemBuilder: (context, index) {
          final student = studentList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Text(student.id ?? ''),
              ),
              title: Text(student.name ?? 'No Name'),
              subtitle: Text("Department: ${student.depermaent ?? 'N/A'}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("CGPA: ${student.cgpa ?? 'N/A'}"),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteStudent(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddStudentDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
