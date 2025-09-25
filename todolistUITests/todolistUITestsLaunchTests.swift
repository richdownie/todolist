//
//  todolistUITestsLaunchTests.swift
//  todolistUITests
//
//  Reverted to XCTest UI tests by Assistant on 9/19/25
//

import XCTest

final class TodolistUITestsLaunchTests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testLaunch() throws {
        // Ensure consistent orientation per test
        XCUIDevice.shared.orientation = .portrait

        let app = XCUIApplication()
        app.launch()

        // Insert steps here to perform after app launch but before taking a screenshot,
        // such as logging into a test account or navigating somewhere in the app

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        XCTContext.runActivity(named: "Attach launch screenshot") { activity in
            activity.add(attachment)
        }

        // Basic sanity: app should be running
        XCTAssertEqual(app.state, .runningForeground, "App should be running in the foreground")
    }

    func testAppHasMainWindowAndScreenshot() throws {
        // Ensure consistent orientation per test
        XCUIDevice.shared.orientation = .portrait

        let app = XCUIApplication()
        app.launch()

        // Basic sanity check that the app is running and has at least one window
        XCTAssertEqual(app.state, .runningForeground, "App should be running in the foreground")

        // Attempt to find a main window and assert it exists
        let window = app.windows.element(boundBy: 0)
        XCTAssertTrue(window.exists, "Expected at least one window to exist")

        // Capture a second screenshot for test artifacts
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Main Window"
        attachment.lifetime = .keepAlways
        XCTContext.runActivity(named: "Attach main window screenshot") { activity in
            activity.add(attachment)
        }
    }
}
