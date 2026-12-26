import Foundation

enum HomeTab: String, CaseIterable, Identifiable {
    case home = "Home"
    case explore = "Explore"
    case library = "Library"
    case profile = "Profile"

    var id: String { rawValue }

    static func fromLaunchArguments(_ arguments: [String] = ProcessInfo.processInfo.arguments) -> HomeTab {
        guard let index = arguments.firstIndex(of: "-selectedTab"),
              index + 1 < arguments.count
        else {
            return .home
        }
        let value = arguments[index + 1]
        return HomeTab.allCases.first { $0.rawValue.caseInsensitiveCompare(value) == .orderedSame } ?? .home
    }
}
