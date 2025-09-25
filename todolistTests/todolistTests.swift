//
//  todolistTests.swift
//  todolistTests
//
//  Created by Rich Downie on 9/1/25.
//

import XCTest

class todolistTests: XCTestCase {

    func testExample() throws {
        var todos: [String] = []

        // Test adding an item
        todos.append("Buy milk")
        XCTAssertEqual(todos.count, 1)
        XCTAssertTrue(todos.contains("Buy milk"))

        // Test adding another item
        todos.append("Walk dog")
        XCTAssertEqual(todos.count, 2)

        // Test removing an item
        todos.removeFirst()
        XCTAssertEqual(todos.count, 1)
        XCTAssertFalse(todos.contains("Buy milk"))

        // Test marking as complete (simulate with dictionary)
        var completed: [String: Bool] = ["Walk dog": false]
        completed["Walk dog"] = true
        XCTAssertEqual(completed["Walk dog"], true)
    }

}
