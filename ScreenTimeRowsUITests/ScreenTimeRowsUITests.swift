import XCTest

final class ScreenTimeRowsUITests: XCTestCase {
    private func pause(_ seconds: Double = 1.0) {
        Thread.sleep(forTimeInterval: seconds)
    }

    @MainActor private func snap(_ name: String) {
        let shot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }

    @MainActor func testDemoFlow() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        let scroll = app.scrollViews["mainScroll"]
        XCTAssertTrue(scroll.waitForExistence(timeout: 5))
        pause(2.0)
        snap("home_top")

        scroll.swipeUp(velocity: .slow)
        pause(1.2)
        snap("rows_middle")

        scroll.swipeUp(velocity: .slow)
        pause(1.0)
        scroll.swipeUp(velocity: .slow)
        pause(1.2)
        XCTAssertTrue(app.descendants(matching: .any)["lastSettingRow"].exists)
        snap("scrolled_bottom")

        scroll.swipeDown(velocity: .slow)
        pause(1.0)
        scroll.swipeDown(velocity: .slow)
        pause(1.0)
        scroll.swipeDown(velocity: .slow)
        pause(1.5)
        snap("back_to_top")
    }
}
