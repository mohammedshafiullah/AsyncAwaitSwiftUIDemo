//
//  LoydAsynAwaitUITests.swift
//  LoydAsynAwaitUITests
//
//  Created by mohammed Shafiullah on 02/11/25.
//

// LoydAsynAwaitUITests.swift
import XCTest
@testable import LoydAsynAwait

@MainActor
final class LoydAsynAwaitUITests: XCTestCase {
    var app: XCUIApplication!
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        // If you want to run the app in a special test mode you can pass launch arguments/env here.
        // e.g. app.launchEnvironment["UITEST_MOCK_DATA"] = "1"
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }
  
}

