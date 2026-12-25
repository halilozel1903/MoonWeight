import XCTest

/// Launches the installed app before each test and saves screenshots for the README.
@MainActor
class AppTestCase: XCTestCase {
    let app = XCUIApplication(bundleIdentifier: "tr.com.ussal.MoonWeight")

    override func setUp() async throws {
        continueAfterFailure = false
        app.launch()
    }

    func screenshot(_ name: String) throws {
        guard let folder = ProcessInfo.processInfo.environment["SCREENSHOTS"] else { return }
        let url = URL(fileURLWithPath: folder).appendingPathComponent("\(name).png")
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: url)
    }

    func waitFor(_ element: XCUIElement, _ message: String = "", timeout: TimeInterval = 15) {
        XCTAssertTrue(element.waitForExistence(timeout: timeout), message.isEmpty ? "\(element) is missing" : message)
    }
}

extension XCUIApplication {
    /// The first element that shows this text, alone or next to other text of the same row.
    func text(_ text: String) -> XCUIElement {
        descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@ OR value CONTAINS %@", text, text))
            .firstMatch
    }
}
