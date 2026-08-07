import 'package:flutter_test/flutter_test.dart';
import 'package:workshop8_crud/database_helper.dart';

void main() {
  group('Database CRUD Operations', () {
    setUp(() async {
      // Note: These tests work best on Android/iOS (SQLite)
      // On web, they use mock in-memory storage
    });

    test(
      'CREATE - Insert a single student',
      () async {
        final student = Student(
          id: null,
          name: 'John Doe',
          course: 'ICT107',
          age: 20,
        );

        final id = await DatabaseHelper
            .instance
            .insertStudent(student);

        expect(id, isNotNull);
        expect(id, greaterThan(0));
        print(
          '✅ CREATE: Student inserted with ID $id',
        );
      },
    );

    test(
      'READ - Get all students',
      () async {
        // Insert sample data first
        await DatabaseHelper.instance
            .insertStudent(
              Student(
                name: 'Alice Smith',
                course: 'ICT107',
                age: 21,
              ),
            );
        await DatabaseHelper.instance
            .insertStudent(
              Student(
                name: 'Bob Jones',
                course: 'ICT107',
                age: 22,
              ),
            );

        final students =
            await DatabaseHelper
                .instance
                .getAllStudents();

        expect(students, isNotEmpty);
        expect(
          students.any(
            (s) =>
                s.name == 'Alice Smith',
          ),
          true,
        );
        expect(
          students.any(
            (s) =>
                s.name == 'Bob Jones',
          ),
          true,
        );
        print(
          '✅ READ: Retrieved ${students.length} students',
        );
        for (var student in students) {
          print(
            '   - ${student.name} (${student.course}) Age ${student.age}',
          );
        }
      },
    );

    test(
      'UPDATE - Modify an existing student',
      () async {
        // Insert a student
        final originalStudent = Student(
          name: 'Carol White',
          course: 'ICT107',
          age: 20,
        );
        final id = await DatabaseHelper
            .instance
            .insertStudent(
              originalStudent,
            );

        // Update the student
        final updatedStudent = Student(
          id: id,
          name: 'Carol White',
          course: 'ICT107',
          age: 21, // Changed age
        );
        final rowsUpdated =
            await DatabaseHelper
                .instance
                .updateStudent(
                  updatedStudent,
                );

        expect(
          rowsUpdated,
          greaterThan(0),
        );

        // Verify update
        final students =
            await DatabaseHelper
                .instance
                .getAllStudents();
        final updated = students
            .firstWhere(
              (s) => s.id == id,
            );
        expect(updated.age, equals(21));
        print(
          '✅ UPDATE: Student age updated from 20 to ${updated.age}',
        );
      },
    );

    test(
      'DELETE - Remove a student',
      () async {
        // Insert a student to delete
        final student = Student(
          name: 'David Lee',
          course: 'ICT107',
          age: 23,
        );
        final id = await DatabaseHelper
            .instance
            .insertStudent(student);

        // Verify student exists
        var students =
            await DatabaseHelper
                .instance
                .getAllStudents();
        final beforeCount =
            students.length;

        // Delete the student
        final rowsDeleted =
            await DatabaseHelper
                .instance
                .deleteStudent(id);

        expect(
          rowsDeleted,
          greaterThan(0),
        );

        // Verify deletion
        students = await DatabaseHelper
            .instance
            .getAllStudents();
        expect(
          students.length,
          equals(beforeCount - 1),
        );
        expect(
          students.any(
            (s) => s.id == id,
          ),
          false,
        );
        print(
          '✅ DELETE: Student with ID $id successfully removed',
        );
      },
    );

    test(
      'JSON Import - Bulk insert students',
      () async {
        // Simulate JSON import by creating multiple students
        final studentsToImport = [
          Student(
            name: 'Emma Brown',
            course: 'ICT107',
            age: 19,
          ),
          Student(
            name: 'Frank Miller',
            course: 'ICT107',
            age: 20,
          ),
          Student(
            name: 'Grace Taylor',
            course: 'ICT107',
            age: 21,
          ),
        ];

        await DatabaseHelper.instance
            .insertMany(
              studentsToImport,
            );

        final allStudents =
            await DatabaseHelper
                .instance
                .getAllStudents();

        expect(
          allStudents
              .where(
                (s) =>
                    s.name ==
                        'Emma Brown' ||
                    s.name ==
                        'Frank Miller' ||
                    s.name ==
                        'Grace Taylor',
              )
              .length,
          equals(3),
        );
        print(
          '✅ JSON IMPORT: Successfully imported ${studentsToImport.length} students',
        );
        for (var student
            in allStudents.where(
              (s) =>
                  s.name ==
                      'Emma Brown' ||
                  s.name ==
                      'Frank Miller' ||
                  s.name ==
                      'Grace Taylor',
            )) {
          print(
            '   - ${student.name} (${student.course}) Age ${student.age}',
          );
        }
      },
    );
  });
}
