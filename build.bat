@echo off
echo Building Student Academic Management System (C++14)...
g++ -std=c++14 -Wall -Wextra -Iinclude src/Person.cpp src/AcademicRecord.cpp src/Student.cpp src/Subject.cpp src/Examination.cpp src/Attendance.cpp src/AcademicSystem.cpp src/main_cli.cpp -o sams_cli.exe
if %ERRORLEVEL% NEQ 0 exit /b %ERRORLEVEL%

g++ -std=c++14 -Wall -Wextra -Iinclude src/Person.cpp src/AcademicRecord.cpp src/Student.cpp src/Subject.cpp src/Examination.cpp src/Attendance.cpp src/AcademicSystem.cpp src/HttpServer.cpp src/main_server.cpp -lws2_32 -o sams_server.exe
if %ERRORLEVEL% NEQ 0 exit /b %ERRORLEVEL%

g++ -std=c++14 -Wall -Wextra -Iinclude src/Person.cpp src/AcademicRecord.cpp src/Student.cpp src/Subject.cpp src/Examination.cpp src/Attendance.cpp src/AcademicSystem.cpp tests/test_suite.cpp -o sams_tests.exe
if %ERRORLEVEL% NEQ 0 exit /b %ERRORLEVEL%

echo Build complete!
echo   1. Run tests:     sams_tests.exe
echo   2. Run CLI app:   sams_cli.exe
echo   3. Run Web UI:    sams_server.exe  (then open http://localhost:8080)
