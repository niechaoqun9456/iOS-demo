import XCTest
@testable import MaterialYouHome

final class HomeTabTests: XCTestCase {
    func testDefaultTabIsHome() {
        XCTAssertEqual(HomeTab.fromLaunchArguments(["MaterialYouHome"]), .home)
    }

    func testLaunchArgumentSelectsExplore() {
        XCTAssertEqual(
            HomeTab.fromLaunchArguments(["MaterialYouHome", "-selectedTab", "Explore"]),
            .explore
        )
    }

    func testLaunchArgumentIsCaseInsensitive() {
        XCTAssertEqual(
            HomeTab.fromLaunchArguments(["MaterialYouHome", "-selectedTab", "library"]),
            .library
        )
    }

    func testUnknownLaunchArgumentFallsBackToHome() {
        XCTAssertEqual(
            HomeTab.fromLaunchArguments(["MaterialYouHome", "-selectedTab", "Unknown"]),
            .home
        )
    }
}
