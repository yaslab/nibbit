import Testing

@testable import NibbitKit

@Test func example() async throws {
    // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    // Swift Testing Documentation
    // https://swiftpackageindex.com/swiftlang/swift-testing/documentation
}

@Test func greetingContainsName() {
    #expect(greeting(for: "Nibbit") == "Hello, Nibbit!")
}

@Test(arguments: [" Nibbit ", "\nNibbit\n", " \t\r\nNibbit\n "])
func greetingTrimsName(name: String) {
    #expect(greeting(for: name) == "Hello, Nibbit!")
}

@Test func greetingKeepsWhitespaceInsideName() {
    #expect(greeting(for: " Nibbit Kit ") == "Hello, Nibbit Kit!")
}

@Test(arguments: ["", "   ", "\n", " \t\r\n "])
func greetingForEmptyNameUsesWorld(name: String) {
    #expect(greeting(for: name) == "Hello, world!")
}
