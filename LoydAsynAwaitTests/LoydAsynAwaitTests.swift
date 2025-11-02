//
//  LoydAsynAwaitTests.swift
//  LoydAsynAwaitTests
//
//  Created by mohammed Shafiullah on 02/11/25.
//

import XCTest
@testable import LoydAsynAwait

// MARK: - Mocks

/// Success mock: returns sample students
final class MockStudentServiceSuccess: StudentServiceProtocal_AW {
    func parseStudents() -> [Student] {
        return [
            Student(name: "Sharma", age: 20, height: 170),
            Student(name: "Emma", age: 22, height: 165)
        ]
    }
}

/// Failure mock: always throws a descriptive error
final class MockStudentServiceFailure: StudentServiceProtocal_AW {
    func parseStudents() async throws -> [Student] {
        throw NSError(
            domain: "MockError",
            code: -1,
            userInfo: [NSLocalizedDescriptionKey: "sending only errors, not values"]
        )
    }
}

/// Empty mock: returns empty array
final class MockStudentServiceEmpty: StudentServiceProtocal_AW {
    func parseStudents() -> [Student] {
        return []
    }
}

@MainActor
final class LoydAsynAwaitTests: XCTestCase {

    func test_loadStudents_success_populatesStudents_and_returnsTrue() async {
            // Arrange
            let mock = MockStudentServiceSuccess()
            let vm = StudentVM_AW(service: mock)
            // Act
            let result = await vm.loadStudents_AW()
            // Assert
        XCTAssertTrue(result, "Expected true on successful load")
        XCTAssertEqual(vm.students_AW.count, mock.parseStudents().count, "Expected 2 students")
        XCTAssertEqual(vm.students_AW.first?.name,  mock.parseStudents().first?.name, "Names should match")
            XCTAssertNil(vm.errorMessage)
        }

        func test_loadStudents_failure_setsError_and_returnsFalse() async {
            // Arrange
            let mock = MockStudentServiceFailure()
            let vm = StudentVM_AW(service: mock)
            // Act
            let result = await vm.loadStudents_AW()
            // Assert
            XCTAssertFalse(result, "Expected false when service throws")
            XCTAssertTrue(vm.students_AW.isEmpty, "Students should be empty on failure")
            XCTAssertEqual(vm.errorMessage, "sending only errors, not values")
        }

        func test_loadStudents_empty_returnsTrue_but_studentsEmpty() async {
            // Arrange
            let mock = MockStudentServiceEmpty()
            let vm = StudentVM_AW(service: mock)
            // Act
            let result = await vm.loadStudents_AW()
            // Assert
            XCTAssertTrue(result, "Empty data but no error should return true")
            XCTAssertTrue(vm.students_AW.isEmpty)
            XCTAssertNil(vm.errorMessage)
        }
    
    func test_loadStudents_WrongBundleFilesent() async {
        FileConstants.configure(studentFileName: "DummyFile", studentFileExtension: "json")
               let service = StudentService_AW()
               let vm = StudentVM_AW(service: service)
               // Act
               let success = await vm.loadStudents_AW()
               // Assert
               XCTAssertFalse(success, "Should return false for missing file")
               XCTAssertTrue(vm.students_AW.isEmpty)
               XCTAssertEqual(vm.errorMessage, "Student JSON file not found")

               // Clean up: reset constants
               FileConstants.reset()
    }
}
