//
//  StudentService.swift
//  LoydAsynAwait
//
//  Created by mohammed Shafiullah on 02/11/25.
//
import Foundation
import UIKit
protocol StudentServiceProtocal_AW
{
    func parseStudents() async throws -> [Student]
}
    class StudentService_AW: StudentServiceProtocal_AW {
        func parseStudents() async throws -> [Student] {
            // 1️⃣ Get the file URL
          
            guard let url = Bundle.main.url(
                forResource: FileConstants.studentFileName,
                withExtension: FileConstants.studentFileExtension
            ) else {
                throw NSError(domain: "FileNotFound", code: 404,
                              userInfo: [NSLocalizedDescriptionKey: "Student JSON file not found"])
            }
            
            // 2️⃣ Load data asynchronously
            return try await withCheckedThrowingContinuation { continuation in
                DispatchQueue.global(qos: .background).async {
                    do {
                        let data = try Data(contentsOf: url)
                        let decoded = try JSONDecoder().decode([Student].self, from: data)
                        continuation.resume(returning: decoded)
                    } catch {
                        continuation.resume(throwing: error)
                    }
                }
            }
        }
    }



