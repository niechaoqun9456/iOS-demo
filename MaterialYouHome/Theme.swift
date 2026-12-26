import SwiftUI

enum Theme {
    static let background = Color(hex: 0x121115)
    static let surface = Color(hex: 0x222126)
    static let archiveCard = Color(hex: 0x28272C)
    static let heroStart = Color(hex: 0x6136BB)
    static let heroEnd = Color(hex: 0x9C3870)
    static let designCard = Color(hex: 0xE9DAFF)
    static let projectsCard = Color(hex: 0xE1D8F5)
    static let onPastel = Color(hex: 0x310064)
    static let avatarFill = Color(hex: 0xCBB7FF)
    static let tabIndicator = Color(hex: 0x8155E2)
    static let glow = Color(hex: 0x6136BB)
}

extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
