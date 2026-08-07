# Workshop 8 - Flutter SQLite CRUD Application

## Project Overview

A Flutter application demonstrating:
- ✅ **Client-side SQLite Database** - Local data management
- ✅ **CRUD Operations** - Create, Read, Update, Delete students
- ✅ **JSON Import** - Import student data from JSON files
- ✅ **Cross-platform Support** - Android, iOS, Web, Windows (with platform detection)

## Repository

**GitHub:** https://github.com/gupteey1-sketch/workshop8-flutter-sqlite

### Clone the Repository
```bash
git clone https://github.com/gupteey1-sketch/workshop8-flutter-sqlite.git
cd workshop8_crud
flutter pub get
```

---

## Running the Application

### Option 1: Android Emulator (Recommended for SQLite)
```bash
# Start Android emulator first
flutter emulators
flutter emulators launch <emulator_name>

# Run the app
flutter run -d emulator-5554
# OR just: flutter run (if only one device connected)
```

**Why Android?** SQLite works natively on Android/iOS. Web uses in-memory mock storage.

### Option 2: Web Browser
```bash
flutter run -d chrome
# or
flutter run -d edge
```

**Note:** Web version uses in-memory storage (mock database) instead of SQLite.

### Option 3: iOS Simulator (Mac only)
```bash
open -a Simulator  # Start iOS Simulator
flutter run -d iphone
```

---

## Database Structure

### Table: `students`

```sql
CREATE TABLE students (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  course TEXT NOT NULL,
  age INTEGER NOT NULL
)
```

### Model: `Student` Class
```dart
class Student {
  final int? id;
  final String name;
  final String course;
  final int age;
  
  Student({
    this.id,
    required this.name,
    required this.course,
    required this.age,
  });
}
```

---

## CRUD Operations Examples

### 1. CREATE - Insert a Student

```dart
// Method 1: Single Insert
Student newStudent = Student(
  id: null,  // Auto-generated
  name: "John Doe",
  course: "ICT107",
  age: 20,
);

int id = await DatabaseHelper.instance.insertStudent(newStudent);
print("Student inserted with ID: $id");

// Method 2: Bulk Insert (JSON Import)
List<Student> students = [
  Student(name: "Alice", course: "ICT107", age: 20),
  Student(name: "Bob", course: "ICT107", age: 22),
];

await DatabaseHelper.instance.insertMany(students);
print("${students.length} students imported");
```

### 2. READ - Fetch All Students

```dart
List<Student> students = await DatabaseHelper.instance.getAllStudents();

for (var student in students) {
  print("${student.name} - ${student.course} - Age: ${student.age}");
}
```

**Output Example:**
```
Alice - ICT107 - Age: 20
Bob - ICT107 - Age: 22
Carol - ICT107 - Age: 21
```

### 3. UPDATE - Modify a Student

```dart
Student updatedStudent = Student(
  id: 1,  // Existing student ID
  name: "John Smith",  // Updated name
  course: "ICT107",
  age: 21,  // Updated age
);

int rowsUpdated = await DatabaseHelper.instance.updateStudent(updatedStudent);
print("Rows updated: $rowsUpdated");
```

### 4. DELETE - Remove a Student

```dart
// Delete by ID
int rowsDeleted = await DatabaseHelper.instance.deleteStudent(1);
print("Deleted $rowsDeleted student(s)");
```

---

## JSON Import Feature

### Import From Assets

The app includes `assets/students.json` with sample data:

```json
[
  {
    "name": "Alice Johnson",
    "course": "ICT107",
    "age": 20
  },
  {
    "name": "Bob Smith",
    "course": "ICT107",
    "age": 22
  },
  {
    "name": "Carol Lee",
    "course": "ICT107",
    "age": 21
  }
]
```

### Usage in App

```dart
// In the UI, tap the "Import from JSON" button (📤 icon)

// Behind the scenes:
int importedCount = await JsonImporter.importFromAssets('assets/students.json');
print("Imported $importedCount students from JSON");
```

### Code Implementation

```dart
class JsonImporter {
  static Future<int> importFromAssets(String assetPath) async {
    // 1. Load JSON from assets
    final String jsonString = await rootBundle.loadString(assetPath);
    
    // 2. Decode JSON
    final List<dynamic> jsonList = json.decode(jsonString);
    
    // 3. Map to Student objects
    final students = jsonList
        .map((item) => Student(
              name: item['name'],
              course: item['course'],
              age: item['age'],
            ))
        .toList();
    
    // 4. Bulk insert to database
    await DatabaseHelper.instance.insertMany(students);
    
    return students.length;
  }
}
```

---

## UI Features

### Student List Screen

- **Empty State:** "No students yet. Add one or import JSON."
- **List Items:** Shows name, course, and age
- **Actions:**
  - Tap student → Edit dialog
  - Swipe/long-press → Delete button (🗑️)
  - Floating Action Button (+) → Add new student
  - App Bar Icon (📤) → Import from JSON

### Add/Edit Student Dialog

- Text fields for: Name, Course, Age
- Cancel / Save buttons
- Validates and saves to database

---

## File Structure

```
lib/
├── main.dart                # App entry point & StudentListScreen UI
├── database_helper.dart     # SQLite database operations & Student model
├── json_importer.dart       # JSON import functionality
└── assets/
    └── students.json        # Sample JSON data for import
```

---

## Platform Detection

The app automatically detects the platform:

### Mobile (Android/iOS) → Uses SQLite
- Real database stored on device
- Persistent data
- Full SQL capabilities

### Web (Chrome/Edge) → Uses In-Memory Storage
- Mock data structure
- Works for demo/testing
- Data resets on page refresh

**Code:**
```dart
import 'package:flutter/foundation.dart';

if (kIsWeb) {
  // Use mock storage (in-memory List)
} else {
  // Use SQLite database
}
```

---

## Running the App Step-by-Step

### Step 1: Build & Run
```bash
cd C:\Users\indra\workshop8_crud
flutter run
# OR specify device:
flutter run -d emulator-5554
```

### Step 2: Test CREATE
- Tap the **+** button
- Enter: Name = "Test Student", Course = "ICT107", Age = 20
- Tap Save
- See the student appear in the list

### Step 3: Test READ
- Scroll through the list
- All students should display with name, course, and age

### Step 4: Test UPDATE
- Tap on a student in the list
- Edit the name/age
- Tap Save
- See changes reflected immediately

### Step 5: Test DELETE
- Find a student
- Tap the **🗑️** icon
- Student should be removed from the list

### Step 6: Test JSON Import
- Tap the **📤** icon in the app bar
- See confirmation: "Imported 3 students from JSON"
- New students appear in the list

---

## Development Tips

### Hot Reload During Development
```bash
# In the terminal while app is running:
r     # Hot reload (fast, keeps state)
R     # Hot restart (full restart)
q     # Quit
```

### Debugging
```bash
# View debug output
flutter logs

# Use DevTools
flutter pub global activate devtools
flutter devtools
```

### Add Custom JSON File

1. Create `assets/my_students.json`
2. Update `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/students.json
       - assets/my_students.json
   ```
3. Run `flutter pub get`
4. Use: `JsonImporter.importFromAssets('assets/my_students.json')`

---

## Expected Behavior

| Operation | Web | Android/iOS |
|-----------|-----|-------------|
| Add Student | ✅ In-memory | ✅ SQLite |
| List Students | ✅ Shows mock data | ✅ Shows database |
| Update Student | ✅ Modifies list | ✅ Updates row |
| Delete Student | ✅ Removes from list | ✅ Deletes row |
| JSON Import | ✅ Populates mock | ✅ Imports to DB |
| Data Persistence | ❌ Lost on refresh | ✅ Saved on device |

---

## Troubleshooting

### Issue: "SQLite not supported on web"
**Solution:** Run on Android/iOS emulator instead of web browser.

### Issue: JSON import fails
**Solution:** 
- Verify `assets/students.json` exists
- Check `pubspec.yaml` has correct asset path
- Run `flutter pub get`

### Issue: Database not updating
**Solution:** 
- Try hot restart: `R` key
- Or: `flutter clean && flutter run`

### Issue: File permission errors on OneDrive
**Solution:** Move project to local directory (C:\Users\indra\workshop8_crud)

---

## Learning Outcomes

After completing this workshop, you'll understand:

✅ **SQLite Database** - Local persistent storage
✅ **CRUD Operations** - Create, Read, Update, Delete
✅ **JSON Serialization** - Parse and import JSON data
✅ **Flutter UI** - Building responsive interfaces with State management
✅ **Platform Detection** - Conditional code for different platforms
✅ **Git Workflow** - Version control and collaboration

---

## Next Steps

1. **Try adding more fields:** Modify `Student` class to include email, ID number, etc.
2. **Add search functionality:** Filter students by name or course
3. **Export to JSON:** Save database to JSON file
4. **Add form validation:** Check for empty fields before saving
5. **Try SQL queries:** Add WHERE clauses, sorting, grouping

---

## References

- [Flutter SQLite Documentation](https://pub.dev/packages/sqflite)
- [Flutter JSON Serialization](https://docs.flutter.dev/development/data-and-backend/json)
- [Dart async/await](https://dart.dev/codelabs/async-await)

---

**Last Updated:** 2026-08-07
**Workshop:** ICT107 - Workshop 8 CRUD Operations with SQLite
