import SwiftUI

extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

enum RankColor {
    static let primary    = Color(hex: 0x4F46E5)
    static let accent     = Color(hex: 0xF97316)
    static let background = Color(hex: 0xF8FAFC)
    static let card       = Color.white
    static let border     = Color(hex: 0xE2E8F0)
    static let text       = Color(hex: 0x0F172A)
    static let correct    = Color(hex: 0x10B981)
    static let wrong      = Color(hex: 0xF43F5E)
}
