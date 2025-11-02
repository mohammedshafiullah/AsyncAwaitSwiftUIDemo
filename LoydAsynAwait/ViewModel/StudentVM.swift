//
//  StudentVM.swift
//  LoydAsynAwait
//  Created by mohammed Shafiullah on 02/11/25.
//
import Foundation
import UIKit
import Combine
//class StudentVM :ObservableObject
//{
//    @Published var students: [Student] = []
//    private let studentServiceProtocalObj : StudentServiceProtocal
//    init (studentServiceProtocalObj : StudentServiceProtocal)
//    {
//        self.studentServiceProtocalObj = studentServiceProtocalObj
//    }
//    func loadStudents(completion: @escaping (Bool) -> Void) {
//        self.studentServiceProtocalObj.parseStudents { [weak self] result in
//              switch result {
//              case .success(let decoded):
//                  self?.students = decoded
//                  print("✅ Successfully parsed students.json")
//                  completion(true)
//
//              case .failure(let error):
//                  print("❌ Error parsing JSON: \(error.localizedDescription)")
//                  completion(false)
//              }
//          }
//      }
//}

@MainActor
final class StudentVM_AW: ObservableObject {
    @Published var students_AW: [Student] = []
    @Published var errorMessage: String?

    private let service: StudentServiceProtocal_AW
     // Default initializer (used in ContentView)
     init(service: StudentServiceProtocal_AW ) {
         self.service = service
     }
    
    func loadStudents_AW() async -> Bool {
        do {
            students_AW = try await service.parseStudents()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
