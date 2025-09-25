//
//  TodolistEndToEndUITests.swift
//  todolistUITests
//
//  Created by Assistant on 9/19/25
//

import XCTest

final class TodolistEndToEndUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    override func tearDown() {
        super.tearDown()
    }

    func testAddAndDeleteTodoEndToEnd() throws {
        // Ensure consistent orientation per test
        XCUIDevice.shared.orientation = .portrait

        let app = XCUIApplication()
        app.launch()

        // Validate app launched
        XCTAssertEqual(app.state, .runningForeground, "App should be running in the foreground")

        // Wait for navigation title to appear
        let navigationBar = app.navigationBars["Todo List"]
        let navigationTitle = app.staticTexts["Todo List"]
        let navExists = navigationBar.waitForExistence(timeout: 5.0) || navigationTitle.waitForExistence(timeout: 5.0)
        XCTAssertTrue(navExists, "Navigation bar or title should exist")

        // Locate the actual UI elements from our app
        let textField = app.textFields["todoTextField"]
        XCTAssertTrue(textField.waitForExistence(timeout: 5.0), "Text field should exist")

        let addButton = app.buttons["addTodoButton"]
        XCTAssertTrue(addButton.waitForExistence(timeout: 5.0), "Add button should exist")

        // Initial state: disabled add button
        XCTAssertFalse(addButton.isEnabled, "Add button should be initially disabled")

        // Enter a unique todo title
        let uniqueTitle = "Test Todo \(UUID().uuidString.prefix(6))"

        textField.tap()
        textField.typeText(uniqueTitle)

        // Wait for button to become enabled after typing
        let deadline = Date().addingTimeInterval(3.0)
        while !addButton.isEnabled && Date() < deadline {
            Thread.sleep(forTimeInterval: 0.1)
        }
        XCTAssertTrue(addButton.isEnabled, "Add button should become enabled after entering text")

        // Tap the add button to create the todo
        addButton.tap()

        // Verify the new todo appears in the list
        let todoText = app.staticTexts[uniqueTitle]
        XCTAssertTrue(todoText.waitForExistence(timeout: 5), "Newly added todo should appear in the list")

        // Take a screenshot after adding
        let addAttachment = XCTAttachment(screenshot: app.screenshot())
        addAttachment.name = "After Adding Todo"
        addAttachment.lifetime = .keepAlways
        XCTContext.runActivity(named: "Attach screenshot after adding todo") { activity in
            activity.add(addAttachment)
        }

        // Delete the todo by tapping the trash button
        let deleteButton = app.buttons["deleteTodoButton"]
        XCTAssertTrue(deleteButton.waitForExistence(timeout: 5), "Delete button should exist")
        deleteButton.tap()

        // Verify the todo is removed from the list
        let disappearDeadline = Date().addingTimeInterval(5.0)
        var disappeared = !todoText.exists
        while !disappeared && Date() < disappearDeadline {
            Thread.sleep(forTimeInterval: 0.1)
            disappeared = !todoText.exists
        }
        XCTAssertTrue(disappeared, "Todo should be removed from the list after deletion")

        // Take a screenshot after deletion
        let deleteAttachment = XCTAttachment(screenshot: app.screenshot())
        deleteAttachment.name = "After Deleting Todo"
        deleteAttachment.lifetime = .keepAlways
        XCTContext.runActivity(named: "Attach screenshot after deleting todo") { activity in
            activity.add(deleteAttachment)
        }
    }
}
