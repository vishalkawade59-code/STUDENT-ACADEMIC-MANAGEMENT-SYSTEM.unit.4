# Student Academic Management System (SAMS)

A complete, persistent **Object-Oriented Software Development (C++)** academic project featuring a **C++14 OOP Core Engine**, an **Interactive Console CLI**, an **Embedded C++ HTTP Server**, and a **Modern Dark Navy & Blue Web Dashboard**.

---

## Key Features

### 1. Dashboard Analytics
- Live KPI cards: **Total Students**, **Total Subjects**, **Average Marks (%)**, and **Overall Attendance (%)**.
- **Department-Wise Statistics** with student counts, average marks, and attendance rates.
- **Recent Student Registrations** timeline.

### 2. Student Management
- Add, update, delete, search (by roll number, name, department, or email), and display all students.
- Duplicate roll number prevention (`DuplicateRollNumberException`) and cascading cleanup on deletion.

### 3. Marks & Grade Management
- Manage curriculum subjects (`CS101`, `CS102`, `MA101`, `EC101`, `ME101`, plus custom subjects).
- Enter and update subject-wise marks with strict validation (`0 <= marks <= maxMarks`).
- Automatic computation of **Total Marks**, **Average Percentage**, **GPA (10-point scale)**, and **Letter Grades** (`A+`, `A`, `B+`, `B`, `C`, `D`, `F`).

### 4. Attendance Management
- Mark session-wise **Present** or **Absent** attendance with dates.
- Calculate subject-wise and overall attendance percentages with `>= 75%` eligibility status.
- Generate individual attendance reports.

### 5. Academic Reports & File Persistence
- Generate complete official academic transcripts combining profile info, subject marks, grades, GPA, and attendance.
- Filter reports by query, department, and grade.
- Export individual reports to `.txt` files (`data/reports/<ROLL>_report.txt`).
- Persistent **CSV & TXT** storage in `data/` (`students.csv`, `subjects.csv`, `marks.csv`, `attendance.csv`, `students_summary.txt`, `system_log.txt`).

---

## OOP Concepts Demonstrated

| Concept | Implementation in This Project | Source Files |
| :--- | :--- | :--- |
| **Classes & Objects** | `Person`, `Student`, `Subject`, `AcademicRecord`, `Examination`, `Attendance`, `AcademicSystem`, `HttpServer` | `include/*.h`, `src/*.cpp` |
| **Constructors** | Default, parameterized, and copy constructors with member initializer lists and validation | `src/Student.cpp`, `src/Subject.cpp`, `src/Examination.cpp`, `src/Attendance.cpp` |
| **Encapsulation** | Private/protected data members accessed strictly through validated getters and setters | `include/Student.h`, `include/Examination.h`, `include/Subject.h` |
| **Abstraction** | Abstract base classes `Person` and `AcademicRecord` containing pure virtual (`= 0`) methods | `include/Person.h`, `include/AcademicRecord.h` |
| **Inheritance** | `Student` inherits `Person`; `Examination` and `Attendance` inherit `AcademicRecord`; custom exceptions inherit `AcademicException` -> `std::runtime_error` | `include/Student.h`, `include/Examination.h`, `include/Attendance.h`, `include/Exceptions.h` |
| **Polymorphism** | `AcademicSystem::formatPolymorphicSummary()` dispatches virtual methods through `const Person*` and `std::vector<const AcademicRecord*>` | `src/AcademicSystem.cpp` |

---

## Setup & Compilation

### Prerequisites
- **Windows:** MinGW `g++` (GCC 6.3+ with C++14 support and `ws2_32` library)
- **Linux / macOS:** `g++` or `clang++` with C++14 support

### Build Everything
On **Windows**, run:
```bat
build.bat
```
Or using `make` / `mingw32-make`:
```bash
mingw32-make
```

---

## Execution Guide

### Option 1: Launch the Modern Web Dashboard (Recommended)
1. Start the embedded C++ HTTP server:
   ```bat
   .\sams_server.exe
   ```
2. Open your browser and visit:
   ```text
   http://localhost:8080
   ```
   *(All UI actions communicate directly with the C++ OOP backend over HTTP REST APIs and persist to `data/`.)*

### Option 2: Run the Interactive C++ Console Application (CLI)
```bat
.\sams_cli.exe
```
Follow the numbered menu (`0–12`) to manage students, marks, attendance, academic reports, and view runtime polymorphism directly in the terminal.

### Option 3: Run the Automated C++ Test Suite
```bat
.\sams_tests.exe
```
Runs 7 automated test suites verifying OOP polymorphism, CRUD & search, grade calculations, attendance tracking, CSV/TXT persistence, exception handling, and dashboard analytics.

---

## Academic Documentation (`docs/`)
- [01 — Problem Statement & Analysis Report](docs/01_Problem_Statement_and_Analysis.md)
- [02 — UML, Class Diagram & Object Relationships](docs/02_UML_Class_Diagram_and_Relationships.md)
- [03 — Flowcharts & Pseudocode](docs/03_Flowcharts_and_Pseudocode.md)
- [04 — Exception Handling & Testing Report](docs/04_Exception_Handling_and_Testing_Report.md)
- [05 — Technical Documentation](docs/05_Technical_Documentation.md)
