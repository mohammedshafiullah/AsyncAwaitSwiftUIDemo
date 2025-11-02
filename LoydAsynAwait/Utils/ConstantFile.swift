//
//  ConstantFile.swift
//  LoydAsynAwait
//
//  Created by mohammed Shafiullah on 02/11/25.
//
import Foundation
enum FileConstants {
    private(set) static var studentFileName = "Stud"
    private(set) static var studentFileExtension = "json"

    /// Dynamically override the file name/extension (useful for tests)
    static func configure(studentFileName: String, studentFileExtension: String) {
        self.studentFileName = studentFileName
        self.studentFileExtension = studentFileExtension
    }

    /// Reset to default values
    static func reset() {
        studentFileName = "Stud"
        studentFileExtension = "json"
    }
}
