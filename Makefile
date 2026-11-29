CXX = g++
CXXFLAGS = -std=c++14 -Wall -Wextra -Iinclude

ifeq ($(OS),Windows_NT)
  LDFLAGS = -lws2_32
  EXE = .exe
else
  LDFLAGS =
  EXE =
endif

CORE_SRCS = src/Person.cpp src/AcademicRecord.cpp src/Student.cpp src/Subject.cpp src/Examination.cpp src/Attendance.cpp src/AcademicSystem.cpp

all: sams_cli$(EXE) sams_server$(EXE) sams_tests$(EXE)

sams_cli$(EXE): $(CORE_SRCS) src/main_cli.cpp
	$(CXX) $(CXXFLAGS) $^ -o $@

sams_server$(EXE): $(CORE_SRCS) src/HttpServer.cpp src/main_server.cpp
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS)

sams_tests$(EXE): $(CORE_SRCS) tests/test_suite.cpp
	$(CXX) $(CXXFLAGS) $^ -o $@

test: sams_tests$(EXE)
	./sams_tests$(EXE)

clean:
	rm -f sams_cli$(EXE) sams_server$(EXE) sams_tests$(EXE)
