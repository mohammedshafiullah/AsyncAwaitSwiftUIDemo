//
//  StudentVM.swift
//  LoydAsynAwait
//  Created by mohammed Shafiullah on 02/11/25.
//
import Foundation
import UIKit
import Combine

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
