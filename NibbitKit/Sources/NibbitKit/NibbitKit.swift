import Foundation

// The Swift Programming Language
// https://docs.swift.org/swift-book
public func hello() {
    print("Hello, world!")
}

/// Returns a greeting for `name`, ignoring leading and trailing whitespace and newlines.
///
/// If nothing remains of the name, the greeting is `Hello, world!`.
public func greeting(for name: String) -> String {
    let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
    return "Hello, \(trimmedName.isEmpty ? "world" : trimmedName)!"
}
