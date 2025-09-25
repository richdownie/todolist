import XCTest

class todolistUITests: XCTestCase {

    @MainActor
    func testAddAndDeleteTodo() throws {
        // Ensure portrait orientation for consistent UI
        XCUIDevice.shared.orientation = .portrait

        let app = XCUIApplication()
        app.launch()

        // Wait for the navigation title to appear
        let navigationBar = app.navigationBars["Todo List"]
        let navigationTitle = app.staticTexts["Todo List"]
        let navExists = navigationBar.waitForExistence(timeout: 5.0) || navigationTitle.waitForExistence(timeout: 5.0)
        XCTAssertTrue(navExists, "Navigation bar or title should exist")

        // Locate controls by accessibility identifiers
        let textField = app.textFields["todoTextField"]
        XCTAssertTrue(textField.waitForExistence(timeout: 5.0), "Text field should exist")

        let addButton = app.buttons["addTodoButton"]
        XCTAssertTrue(addButton.waitForExistence(timeout: 5.0), "Add button should exist")

        // Initial state: disabled add button
        XCTAssertFalse(addButton.isEnabled, "Add button should be initially disabled")

        // Type a todo item
        textField.tap()
        textField.typeText("Buy groceries")

        // Wait up to 3 seconds for the button to become enabled (polling)
        let deadline = Date().addingTimeInterval(3.0)
        while !addButton.isEnabled && Date() < deadline {
            Thread.sleep(forTimeInterval: 0.1)
        }
        XCTAssertTrue(addButton.isEnabled, "Add button should become enabled after entering text")

        // Tap the add button
        addButton.tap()

        // Wait for the todo to appear in the list
        let todoText = app.staticTexts["Buy groceries"]
        XCTAssertTrue(todoText.waitForExistence(timeout: 5.0), "Todo text should appear in list")

        // Tap the delete button for the todo
        let deleteButton = app.buttons["deleteTodoButton"]
        XCTAssertTrue(deleteButton.waitForExistence(timeout: 5.0), "Delete button should exist")
        deleteButton.tap()

        // Verify the todo is removed from the list
        let disappearDeadline = Date().addingTimeInterval(5.0)
        var disappeared = !todoText.exists
        while !disappeared && Date() < disappearDeadline {
            Thread.sleep(forTimeInterval: 0.1)
            disappeared = !todoText.exists
        }
        XCTAssertTrue(disappeared, "Todo text should be removed from list")
    }

    @MainActor
    func testLaunchPerformance() throws {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
