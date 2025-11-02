//
//  Model.swift
//  LoydAsynAwait
//
//  Created by mohammed Shafiullah on 02/11/25.
//

import Foundation
import UIKit

struct Student: Codable, Identifiable {
    let id = UUID()
    let name: String
    let age: Int
    let height: Double
}

