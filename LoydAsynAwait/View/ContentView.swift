//
//  ContentView.swift
//  LoydAsynAwait
//
//  Created by mohammed Shafiullah on 02/11/25.
//

import SwiftUI
import Combine
import Foundation

struct ContentView: View
{
    @StateObject private var studentVM_AW = StudentVM_AW(service: StudentService_AW())
    @State private var isLoaded = false
    var body: some View {
        NavigationView {
                 Group {
                     if isLoaded {
                         //List(studentVM.students)
                         List(studentVM_AW.students_AW) { student in
                             VStack(alignment: .leading) {
                                 Text(student.name)
                                     .font(.headline)
                                 Text("Age: \(student.age)")
                                 Text(String(format: "Height: %.1f cm", student.height))
                                     .foregroundColor(.gray)
                             }
                         }
                     } else {
                         ProgressView("Loading students...")
                     }
                 }
                 .navigationTitle("Students")
             }
//        .onAppear {
//            studentVM.loadStudents { success in
//                          isLoaded = success
//                      }
//        }
        .task { // 👈 async/await version of onAppear
            isLoaded = await studentVM_AW.loadStudents_AW()
                }
    }
}

