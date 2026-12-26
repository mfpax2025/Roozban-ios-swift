import Foundation
import RoozbanCore

// Developer tools for روزبان. Commands arrive in later phases (strings: iOS-10, schema dump: iOS-07).
let arguments = CommandLine.arguments.dropFirst()

switch arguments.first {
case nil, "help", "--help":
    print("roozban-tools — usage: roozban-tools <command>")
    print("Commands: help")
default:
    print("Unknown command: \(arguments.first!)")
    exit(1)
}
