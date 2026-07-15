import SwiftUI

extension Color {
    // 品牌主色
    static let folkPrimary = Color(red: 0.72, green: 0.25, blue: 0.20)     // 中国红
    static let folkSecondary = Color(red: 0.85, green: 0.65, blue: 0.30)   // 暖金
    static let folkAccent = Color(red: 0.20, green: 0.45, blue: 0.60)      // 靛蓝
    static let folkBackground = Color(red: 0.97, green: 0.95, blue: 0.92)  // 宣纸色
    static let folkDark = Color(red: 0.15, green: 0.12, blue: 0.10)        // 墨色
    
    // 类别颜色
    static let embroideryRed = Color(red: 0.80, green: 0.20, blue: 0.25)
    static let ceramicBlue = Color(red: 0.20, green: 0.40, blue: 0.70)
    static let silverGray = Color(red: 0.65, green: 0.67, blue: 0.70)
    static let paperCutRed = Color(red: 0.90, green: 0.15, blue: 0.15)
    static let weaveGold = Color(red: 0.80, green: 0.65, blue: 0.20)
    static let lacquerBlack = Color(red: 0.10, green: 0.08, blue: 0.08)
    static let woodBrown = Color(red: 0.55, green: 0.35, blue: 0.20)
    static let dyeIndigo = Color(red: 0.15, green: 0.25, blue: 0.55)
    
    // 状态颜色
    static let statusGreen = Color(red: 0.20, green: 0.70, blue: 0.35)
    static let statusBlue = Color(red: 0.20, green: 0.50, blue: 0.85)
    static let statusOrange = Color(red: 0.90, green: 0.60, blue: 0.15)
    static let statusGray = Color(red: 0.55, green: 0.55, blue: 0.55)
    static let statusRed = Color(red: 0.85, green: 0.25, blue: 0.25)
    
    // 徽章颜色
    static let goldBadge = Color(red: 0.90, green: 0.75, blue: 0.20)
    static let silverBadge = Color(red: 0.75, green: 0.78, blue: 0.82)
    static let bronzeBadge = Color(red: 0.75, green: 0.50, blue: 0.25)
    static let copperBadge = Color(red: 0.70, green: 0.45, blue: 0.30)
    
    // 从名称获取颜色
    static func fromName(_ name: String) -> Color {
        switch name {
        case "EmbroideryRed": return .embroideryRed
        case "CeramicBlue": return .ceramicBlue
        case "SilverGray": return .silverGray
        case "PaperCutRed": return .paperCutRed
        case "WeaveGold": return .weaveGold
        case "LacquerBlack": return .lacquerBlack
        case "WoodBrown": return .woodBrown
        case "DyeIndigo": return .dyeIndigo
        case "GoldBadge": return .goldBadge
        case "SilverBadge": return .silverBadge
        case "BronzeBadge": return .bronzeBadge
        case "CopperBadge": return .copperBadge
        case "StatusGreen": return .statusGreen
        case "StatusBlue": return .statusBlue
        case "StatusOrange": return .statusOrange
        case "StatusGray": return .statusGray
        case "StatusRed": return .statusRed
        default: return .gray
        }
    }
}

/// 应用主题配置
struct FolkTheme {
    static let cornerRadius: CGFloat = 12
    static let cardPadding: CGFloat = 16
    static let sectionSpacing: CGFloat = 20
}
