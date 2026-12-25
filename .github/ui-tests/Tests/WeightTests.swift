import XCTest

final class WeightTests: AppTestCase {
    func testShowsTheWeightOnTheMoon() throws {
        let field = app.textFields["weight"]
        waitFor(field)
        field.tap()
        field.typeText("72")
        app.buttons["Done"].tap()

        waitFor(app.text("12.0 kg")) // 72 x 0.166
        XCTAssertTrue(app.text("169.9 kg").exists) // Jupiter
        sleep(1)
        try screenshot("weight")
    }

    func testRefusesZero() {
        let field = app.textFields["weight"]
        waitFor(field)
        field.tap()
        field.typeText("0")
        waitFor(app.text("Enter a number above zero."))
    }
}
