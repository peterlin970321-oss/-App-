//
//  ______App__________App__________App__________App__________App__________App___UITestsLaunchTests.swift
//  模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面 模仿上架的 App 畫面UITests
//
//  Created by 林佳諒 on 2026/4/5.
//

import XCTest

final class ______App__________App__________App__________App__________App__________App___UITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        // Insert steps here to perform after app launch but before taking a screenshot,
        // such as logging into a test account or navigating somewhere in the app

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
