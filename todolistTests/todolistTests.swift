//
//  todolistTests.swift
//  todolistTests
//
//  Created by Rich Downie on 9/1/25.
//

import Testing

struct todolistTests {

    @Test func example() async throws {
        var todos: [String] = []

        // Test adding an item
        todos.append("Buy milk")
        #expect(todos.count == 1)
        #expect(todos.contains("Buy milk"))

        // Test adding another item
        todos.append("Walk dog")
        #expect(todos.count == 2)

        // Test removing an item
        todos.removeFirst()
        #expect(todos.count == 1)
        #expect(!todos.contains("Buy milk"))

        // Test marking as complete (simulate with dictionary)
        var completed: [String: Bool] = ["Walk dog": false]
        completed["Walk dog"] = true
        #expect(completed["Walk dog"] == true)
    }

}
